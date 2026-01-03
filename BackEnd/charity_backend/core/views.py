import traceback
from django.conf import settings
from decimal import Decimal
from datetime import timedelta
from django.views.decorators.csrf import csrf_exempt
from django.utils import timezone
from django.db import IntegrityError, transaction as db_transaction
from django.utils.decorators import method_decorator
from django.core.files.storage import default_storage
from django.contrib.auth import authenticate, logout
from django.middleware.csrf import get_token
from django.db.models import Prefetch, Sum
from django.contrib.auth.hashers import check_password
from django.contrib.sessions.models import Session
from rest_framework import viewsets, status
from rest_framework.permissions import AllowAny
from rest_framework.decorators import api_view, permission_classes, action
from rest_framework.response import Response
from .models import ( User, Donor, Beneficiary, Staff, Transaction, Report, HelpRequest,
GeneralDonationAllocation   )
from .utils import generate_unique_user_id
from django.views.decorators.csrf import csrf_exempt
from datetime import date
from .serializers import (
    UserSerializer, DonorSerializer, BeneficiarySerializer,
    StaffSerializer, TransactionSerializer, ReportSerializer,
    HelpRequestSerializer,DonationHistorySerializer,
)
from django.utils import timezone

class UserViewSet(viewsets.ModelViewSet):
    queryset = User.objects.all()
    serializer_class = UserSerializer


class DonorViewSet(viewsets.ModelViewSet):
    queryset = Donor.objects.all()
    serializer_class = DonorSerializer

    # custom action for history
    @action(detail=True, methods=["get"], url_path="history")
    def history(self, request, pk=None):
        donor = self.get_object()
        transactions = Transaction.objects.filter(donor=donor).order_by("-transaction_at")
        serializer = TransactionSerializer(transactions, many=True)
        return Response(serializer.data)

class BeneficiaryViewSet(viewsets.ModelViewSet):
    queryset = Beneficiary.objects.all()
    serializer_class = BeneficiarySerializer

    @action(detail=True, methods=['post'])
    def allocate(self, request, pk=None):
        beneficiary = self.get_object()
        amount = request.data.get("amount")
        staff_id = request.data.get("staff_id")

        if not amount or float(amount) <= 0:
            return Response({"error": "Invalid amount"}, status=status.HTTP_400_BAD_REQUEST)

        try:
            staff_user = User.objects.get(user_id=staff_id)
        except User.DoesNotExist:
            return Response({"error": "Staff not found"}, status=status.HTTP_404_NOT_FOUND)

        # Created this for staff allocation transaction
        txn = Transaction.objects.create(
            beneficiary=beneficiary,
            transaction_amount=amount,
            donor=None,  # added because donor didn’t trigger this
            handled_by=staff_user,
        )

        return Response(
            {
                "success": f"Allocated {amount} to {beneficiary.name}",
                "transaction_id": txn.transaction_id,
            },
            status=status.HTTP_201_CREATED,
        )


class StaffViewSet(viewsets.ModelViewSet):
    queryset = Staff.objects.all()
    serializer_class = StaffSerializer


class TransactionViewSet(viewsets.ModelViewSet):
    """
    Handles donor-triggered transactions.
    Staff allocations (general donations) are handled separately in staff_allocate_general.
    """
    queryset = Transaction.objects.all()
    serializer_class = TransactionSerializer

    @method_decorator(csrf_exempt)  
    def create(self, request, *args, **kwargs):
        data = request.data.copy()

        
        user_id = request.data.get("user_id") or request.query_params.get("user_id")
        if not user_id:
            return Response({"error": "User ID is required"}, status=400)

        try:
            donor = Donor.objects.get(user__user_id=user_id)
        except Donor.DoesNotExist:
            return Response({"error": "Donor not found"}, status=404)

        data["donor"] = donor.donor_id  # ensure correct donor is attached

        
        beneficiary_data = data.get("beneficiary")
        beneficiary_id = None

        if isinstance(beneficiary_data, dict):
            beneficiary_id = beneficiary_data.get("beneficiary_id")
        elif beneficiary_data:
            beneficiary_id = beneficiary_data

        # Remove legacy/unused fields
        data.pop("donation_type", None)
        data.pop("donation_category", None)  

        serializer = self.get_serializer(data=data)
        serializer.is_valid(raise_exception=True)

        try:
            with db_transaction.atomic():
                self.perform_create(serializer)

                # Fulfill latest approved HelpRequest if beneficiary-specific
                if beneficiary_id:
                    last_hr = (
                        HelpRequest.objects
                        .filter(beneficiary_id=beneficiary_id, status="approved")
                        .order_by("-submitted_at")
                        .first()
                    )
                    if last_hr:
                        last_hr.status = "fulfilled"
                        last_hr.save(update_fields=["status"])

        except IntegrityError as e:
            return Response({"error": "Database integrity error", "details": str(e)}, status=400)
        except Exception as e:
            import traceback
            traceback.print_exc()
            return Response({"error": "Invalid data", "details": str(e)}, status=400)

        headers = self.get_success_headers(serializer.data)
        return Response(serializer.data, status=201, headers=headers)





class ReportViewSet(viewsets.ModelViewSet):
    queryset = Report.objects.all()
    serializer_class = ReportSerializer


#registration_API
@api_view(["POST"])
@permission_classes([AllowAny])
def register_user(request):
    data = request.data or {}

    # Basic required fields server-side
    required = ["first_name", "phone", "password", "role"]
    missing = [f for f in required if not data.get(f)]
    if missing:
        return Response(
            {"errors": {f: "This field is required." for f in missing}},
            status=status.HTTP_400_BAD_REQUEST
        )

    try:
        # Normalize inputs
        first_name = str(data.get("first_name", "")).strip()
        phone = str(data.get("phone", "")).strip()
        password = data.get("password")
        role_raw = str(data.get("role", "")).strip()
        role_norm = role_raw.lower()

        # Optional fields
        mid_name = data.get("mid_name")
        last_name = data.get("last_name")
        email = data.get("email") or None
        gender = data.get("gender")
        age = data.get("age")
        state = data.get("state")
        city = data.get("city")
        area = data.get("area")
        pin = data.get("pin")

        # Generate unique user id
        user_id = generate_unique_user_id(first_name, phone)

        # Create User (note: should hash passwords later)
        user = User.objects.create(
            user_id=user_id,
            password=password,
            first_name=first_name,
            mid_name=mid_name,
            last_name=last_name,
            phone=phone,
            email=email,
            gender=gender,
            age=age,
            role=role_raw,   
            state=state,
            city=city,
            area=area,
            pin=pin,
        )

        # Create role-specific records
        if role_norm == "donor":
            Donor.objects.create(
                user=user,
                occupation=data.get("occupation", "")
            )

        elif role_norm == "beneficiary":
            # map frontend helpType to category_of_help
            help_type = data.get("helpType") or data.get("category_of_help")
            cat = None
            if help_type:
                ht = str(help_type).lower()
                if "medic" in ht:
                    cat = "medical"
                else:
                    cat = "education"
            else:
                cat = data.get("category_of_help") or "education"

            Beneficiary.objects.create(
                user=user,
                category_of_help=cat,
                document_type=data.get("document_type", "aadhar"),
                document_number=data.get("document_number", "")
            )

        elif role_norm == "staff":
            Staff.objects.create(
                user=user,
                qualification=data.get("qualification", ""),
                date_of_join=date.today()
            )

        # Success
        return Response(
            {"message": "Registration successful", "user_id": user.user_id, "role": user.role},
            status=status.HTTP_201_CREATED
        )

    except IntegrityError as e:
        
        return Response({"error": "Integrity error", "details": str(e)}, status=status.HTTP_400_BAD_REQUEST)

    except Exception as e:
        
        traceback.print_exc()
        return Response({"error": "Server error", "details": str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)


@api_view(["POST"])
@permission_classes([AllowAny])  
def login_user(request):
    data = request.data
    user_id = data.get("user_id")
    password = data.get("password")

    try:
        user = User.objects.get(user_id=user_id)

        if user.password != password:  
            return Response({"error": "Invalid password"}, status=status.HTTP_400_BAD_REQUEST)

        # Ensuring  session is created
        request.session.create()
        request.session["user_id"] = user.user_id
        request.session["role"] = user.role
        request.session.save()

        verification_status = None
        if user.role == "Beneficiary":
            try:
                beneficiary = Beneficiary.objects.get(user=user)
                verification_status = beneficiary.verification_status
            except Beneficiary.DoesNotExist:
                verification_status = "not_submitted"

        return Response({
            "message": "Login successful",
            "user_id": user.user_id,
            "role": user.role,
            "first_name": user.first_name,
            "verification_status": verification_status
        }, status=status.HTTP_200_OK)

    except User.DoesNotExist:
        return Response({"error": "User not found"}, status=status.HTTP_404_NOT_FOUND)

# session log_out function
@csrf_exempt
@api_view(["POST"])
def logout_user(request):
    """Logs out the user by clearing the session."""
    try:
        logout(request)  # removes session data
        request.session.flush()  # ensures session is fully cleared
        return Response({"message": "Logged out successfully"}, status=status.HTTP_200_OK)
    except Exception as e:
        return Response({"error": str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)


# Staff-only: list beneficiaries
@api_view(["GET"])
def list_beneficiaries(request):
    role = request.session.get("role")
    if role != "Staff":
        return Response(
            {"error": "Permission denied. Only staff can view beneficiaries."},
            status=status.HTTP_403_FORBIDDEN
        )

    #  Auto-cleanup: remove pending/rejected older than 24h
    expiry_time = timezone.now() - timedelta(hours=24)
    old_beneficiaries = Beneficiary.objects.filter(
        verification_status__in=["pending", "rejected"],
        user__created_at__lt=expiry_time
    )

    for b in old_beneficiaries:
        b.user.delete()  

    #  Fetch ONLY pending beneficiaries (for staff approval)
    beneficiaries = Beneficiary.objects.filter(
        verification_status="pending"
    ).select_related("user").order_by("beneficiary_id")

    data = [
        {
            "beneficiary_id": b.beneficiary_id,
            "name": f"{b.user.first_name} {b.user.last_name or ''}".strip(),
            "phone": b.user.phone,
            "category_of_help": b.category_of_help,
            "verification_status": b.verification_status,
            "created_at": b.user.created_at.isoformat() if b.user.created_at else None,
        }
        for b in beneficiaries
    ]
    return Response(data, status=status.HTTP_200_OK)



# Staff-only: view beneficiary details
@api_view(["GET"])
def beneficiary_details(request, beneficiary_id):
    role = request.session.get("role")
    if role != "Staff":
        return Response({"error": "Permission denied. Only staff can view details."},
                        status=status.HTTP_403_FORBIDDEN)

    try:
        b = Beneficiary.objects.select_related("user").get(pk=beneficiary_id)
        data = {
            "beneficiary_id": b.beneficiary_id,
            "username": b.user.user_id,
            "name": f"{b.user.first_name} {b.user.last_name or ''}",
            "phone": b.user.phone,
            "email": b.user.email,
            "state": b.user.state,
            "city": b.user.city,
            "area": b.user.area,
            "pin_number": b.user.pin,
            "street": b.user.area,  
            "category_of_help": b.category_of_help,
            "verification_status": b.verification_status,
            "valid_id": f"{b.document_type}: {b.document_number}" if b.document_number else None,
            "document_url": request.build_absolute_uri(settings.MEDIA_URL + b.document_path) if b.document_path else None,
        }
        return Response(data, status=status.HTTP_200_OK)

    except Beneficiary.DoesNotExist:
        return Response({"error": "Beneficiary not found"}, status=status.HTTP_404_NOT_FOUND)




@api_view(["PATCH"])
def update_beneficiary_status(request, beneficiary_id):
    role = request.session.get("role")
    if role != "Staff":
        return Response(
            {"error": "Permission denied. Only staff can update status."},
            status=status.HTTP_403_FORBIDDEN
        )

    try:
        beneficiary = Beneficiary.objects.select_related("user").get(pk=beneficiary_id)
        new_status = request.data.get("verification_status")

        if new_status not in ["approved", "rejected", "pending"]:
            return Response({"error": "Invalid status"}, status=status.HTTP_400_BAD_REQUEST)

        #  Checking  if older than 24h
        if new_status in ["rejected", "pending"]:
            if beneficiary.user.created_at < timezone.now() - timedelta(hours=24):
                # delete user + beneficiary (cascades to related)
                beneficiary.user.delete()
                return Response(
                    {"message": f"Beneficiary {beneficiary_id} auto-deleted due to {new_status} >24h"},
                    status=status.HTTP_200_OK
                )

        #  Otherwise just update normally
        beneficiary.verification_status = new_status
        beneficiary.save()
        return Response({"message": f"Beneficiary {beneficiary_id} marked as {new_status}"})

    except Beneficiary.DoesNotExist:
        return Response({"error": "Beneficiary not found"}, status=status.HTTP_404_NOT_FOUND)



@api_view(["GET"])
@permission_classes([AllowAny]) 
def beneficiary_profile(request, user_id):
    """Fetch beneficiary details for a specific user_id"""
    try:
        user = User.objects.get(user_id=user_id, role="Beneficiary")
        beneficiary = Beneficiary.objects.get(user=user)

        data = {
            "user_id": user.user_id,
            "name": f"{user.first_name} {user.last_name or ''}",
            "phone": user.phone,
            "category_of_help": beneficiary.category_of_help,
            "verification_status": beneficiary.verification_status,
        }
        return Response(data, status=status.HTTP_200_OK)

    except User.DoesNotExist:
        return Response({"error": "User not found"}, status=status.HTTP_404_NOT_FOUND)
    except Beneficiary.DoesNotExist:
        return Response({"error": "Beneficiary record not found"}, status=status.HTTP_404_NOT_FOUND)



@api_view(["POST"])
def submit_help_request(request):
    try:
        user_id = request.data.get("user_id")
        if not user_id:
            return Response({"error": "user_id is required"}, status=400)

        try:
            user = User.objects.get(user_id=user_id, role="Beneficiary")
            beneficiary = Beneficiary.objects.get(user=user)
        except User.DoesNotExist:
            return Response({"error": "User not found"}, status=404)
        except Beneficiary.DoesNotExist:
            return Response({"error": "Beneficiary record not found"}, status=404)

        # Check pending requests
        pending_count = HelpRequest.objects.filter(beneficiary=beneficiary, status='pending').count()
        if pending_count >= 2:
            return Response({"error": "You cannot have more than 2 active requests."}, status=400)

        # Get data
        category = request.data.get("category_of_help")
        description = request.data.get("description")
        money_required = request.data.get("money_required")
        document = request.FILES.get("document")

        if not category or not description or not money_required:
            return Response({"error": "category_of_help, description, and money_required are required."}, status=400)

        # Save file properly
        saved_document = None
        if document:
            saved_document = default_storage.save(f"help_docs/{beneficiary.user.user_id}_{document.name}", document)

        # Create help request
        help_request = HelpRequest.objects.create(
            beneficiary=beneficiary,
            category_of_help=category,
            description=description,
            money_required=money_required,
            document=saved_document,  # save file path
            verified_by=None
        )

        # Serialize with context for absolute URL
        serializer = HelpRequestSerializer(help_request, context={'request': request})
        return Response(serializer.data, status=201)

    except Exception as e:
        import traceback
        traceback.print_exc()
        return Response({"error": f"Error submitting help request: {str(e)}"}, status=500)






from django.db.models import Sum

@api_view(["GET"])
def beneficiary_transactions(request, user_id):
    """Return all transactions and allocations for a specific beneficiary."""
    try:
        user = User.objects.get(user_id=user_id, role="Beneficiary")
        beneficiary = Beneficiary.objects.get(user=user)

        #  Direct donor donations
        transactions = Transaction.objects.filter(
            beneficiary=beneficiary
        ).select_related("donor__user")

        #  Allocations from general donations
        allocations = GeneralDonationAllocation.objects.filter(
            beneficiary=beneficiary
        ).select_related("transaction__donor__user", "handled_by__user")

        data = []

        # Direct donor donations
        for t in transactions:
            data.append({
                "transaction_id": t.transaction_id,
                "transaction_amount": float(t.transaction_amount),
                "transaction_at": t.transaction_at,
                "transaction_mode": t.transaction_mode,
                "donor_name": t.donor.user.first_name if t.donor else "Unknown",
                "donation_category": t.donation_category,
                "source": "Direct Donor"
            })

        # General allocations
        for alloc in allocations:
            staff_name = alloc.handled_by.user.first_name if alloc.handled_by else "Staff"
            data.append({
                "transaction_id": alloc.transaction.transaction_id,
                "transaction_amount": float(alloc.allocated_amount),
                "transaction_at": alloc.allocated_at,
                "transaction_mode": alloc.transaction.transaction_mode,
                #  Showing staff name here as provider instead of donor for general donation
                "donor_name": f"Allocated by Staff- {staff_name}",
                "donation_category": alloc.beneficiary.category_of_help,
                "source": f"Allocated by {staff_name}"
            })

        #  Sort by latest first
        data.sort(key=lambda x: x["transaction_at"], reverse=True)

        return Response(data, status=200)

    except User.DoesNotExist:
        return Response({"error": "User not found"}, status=404)
    except Beneficiary.DoesNotExist:
        return Response({"error": "Beneficiary record not found"}, status=404)




@api_view(["GET"])
def check_session(request):
    user_id = request.session.get("user_id")
    role = request.session.get("role")
    if user_id and role:
        return Response({"user_id": user_id, "role": role}, status=200)
    return Response({"error": "Not logged in"}, status=401)


@api_view(["GET"])
def staff_list_help_requests(request):
    try:
        role = request.session.get("role")
        if role != "Staff":
            return Response({"error": "Only staff can view help requests."}, status=403)

        help_requests = HelpRequest.objects.select_related("beneficiary__user", "verified_by__user").all().order_by("-submitted_at")
        # using the  serializer to include document_url(that i created)
        serializer = HelpRequestSerializer(help_requests, many=True, context={'request': request})
        return Response(serializer.data, status=200)

    except Exception as e:
        import traceback
        traceback.print_exc()
        return Response({"error": f"Server error: {str(e)}"}, status=500)




@api_view(["PATCH"])
def verify_help_request(request, request_id):
    role = request.session.get("role")
    if role != "Staff":
        return Response({"error": "Only staff can verify requests."}, status=403)

    try:
        help_request = HelpRequest.objects.get(request_id=request_id)
        staff_user_id = request.session.get("user_id")
        staff = Staff.objects.get(user__user_id=staff_user_id)

        new_status = request.data.get("status")
        if new_status not in ["approved", "rejected"]:
            return Response({"error": "Invalid status"}, status=400)

        help_request.status = new_status
        help_request.verified_by = staff
        help_request.verification_date = timezone.now()
        help_request.save()

        serializer = HelpRequestSerializer(help_request, context={"request": request})
        return Response(serializer.data, status=200)

    except HelpRequest.DoesNotExist:
        return Response({"error": "Help request not found"}, status=404)


@api_view(["GET"])
def donor_transactions(request, donor_id):
    """
    Return all transactions made by a specific donor with extra details:
    - Beneficiary info
    - Staff handled
    - Help request description and latest status (if any)
    """
    try:
        donor = Donor.objects.get(pk=donor_id)
        transactions = Transaction.objects.filter(donor=donor).select_related(
            "beneficiary__user", "handled_by__user"
        )

        data = []
        for t in transactions:
            help_desc = None
            help_status = None
            if t.beneficiary:
                hr = HelpRequest.objects.filter(
                    beneficiary=t.beneficiary, 
                    status__in=["approved", "fulfilled"]
                ).order_by("-submitted_at").first()
                if hr:
                    help_desc = hr.description
                    help_status = hr.status 

            data.append({
                "transaction_id": t.transaction_id,
                "transaction_amount": float(t.transaction_amount),
                "transaction_at": t.transaction_at,
                "beneficiary": {
                    "beneficiary_id": t.beneficiary.beneficiary_id,
                } if t.beneficiary else None,
                "beneficiary_name": t.beneficiary.user.first_name if t.beneficiary else None,
                "handled_by_name": t.handled_by.user.first_name if t.handled_by else None,
                "help_request_description": help_desc,
                "help_request_status": help_status  
            })

        return Response(data, status=status.HTTP_200_OK)

    except Donor.DoesNotExist:
        return Response({"error": "Donor not found"}, status=status.HTTP_404_NOT_FOUND)
    except Exception as e:
        import traceback
        traceback.print_exc()
        return Response({"error": str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)



@api_view(["GET"])
def donor_donation_history(request):
    user_id = request.query_params.get("user_id")
    if not user_id:
        return Response({"error": "User ID not provided"}, status=400)

    try:
        donor = Donor.objects.get(user__user_id=user_id)
    except Donor.DoesNotExist:
        return Response({"error": "Donor not found"}, status=404)

    transactions = Transaction.objects.filter(
        donor=donor
    ).select_related("beneficiary__user", "handled_by__user").order_by("-transaction_at")

    data = []
    for t in transactions:
        # Decide category properly
        if t.beneficiary:
            donation_category = t.beneficiary.category_of_help
            donation_type = "Beneficiary"
        else:
            donation_category = "General"
            donation_type = "General"

        txn_data = {
            "transaction_id": t.transaction_id,
            "transaction_amount": float(t.transaction_amount),
            "transaction_at": t.transaction_at,
            "transaction_mode": t.transaction_mode,
            "donor_name": t.donor.user.first_name,
            "donation_category": donation_category,
            "donation_type": donation_type,   
            "beneficiary": {"beneficiary_id": t.beneficiary.beneficiary_id} if t.beneficiary else None,
            "beneficiary_name": t.beneficiary.user.first_name if t.beneficiary else None,
            "handled_by_name": t.handled_by.user.first_name if t.handled_by else None,
            "help_request_description": None,
            "help_request_status": None,
            "allocations": []
        }

        # Beneficiary-specific donation -> attach help request info
        if t.beneficiary:
            hr = HelpRequest.objects.filter(
                beneficiary=t.beneficiary
            ).order_by("-submitted_at").first()
            if hr:
                txn_data["help_request_description"] = hr.description
                txn_data["help_request_status"] = hr.status

        # General donation ->list allocations
        if not t.beneficiary:
            for alloc in t.allocations.select_related("beneficiary__user", "handled_by__user").all():
                txn_data["allocations"].append({
                    "allocated_amount": float(alloc.allocated_amount),
                    "beneficiary_name": alloc.beneficiary.user.first_name,
                    "handled_by_name": alloc.handled_by.user.first_name if alloc.handled_by else None,
                    "allocated_at": alloc.allocated_at,
                })

        data.append(txn_data)

    return Response(data)















@api_view(["GET"])
def approved_help_requests(request):
    """
    Return all approved help requests for donors to view and donate.
    """
    try:
        help_requests = HelpRequest.objects.filter(status="approved").select_related("beneficiary__user")
        data = [
            {
                "request_id": hr.request_id,
                "beneficiary_id": hr.beneficiary.beneficiary_id,
                "beneficiary_name": f"{hr.beneficiary.user.first_name} {hr.beneficiary.user.last_name or ''}",
                "help_type": hr.category_of_help,
                "requirement": hr.description,
                "money_required": float(hr.money_required),
                "status": hr.status,
            }
            for hr in help_requests
        ]
        return Response(data, status=200)
    except Exception as e:
        import traceback
        traceback.print_exc()
        return Response({"error": f"Server error: {str(e)}"}, status=500)

@api_view(["GET"])
def current_donor(request):
    """
    Returns the logged-in donor info based on session.
    """
    user_id = request.session.get("user_id")
    role = request.session.get("role")
    
    if not user_id or role != "Donor":
        return Response({"error": "Not logged in as donor"}, status=401)
    
    try:
        user = User.objects.get(user_id=user_id)
        donor = Donor.objects.get(user=user)
        data = {
            "user_id": user.user_id,
            "first_name": user.first_name,
            "last_name": user.last_name,
            "phone": user.phone,
            "email": user.email,
            "role": user.role
        }
        return Response(data, status=200)
    except Exception as e:
        return Response({"error": str(e)}, status=500)

from decimal import Decimal

@api_view(["POST"])
def staff_allocate_general(request, beneficiary_id):
    """
    Staff allocates general donations to a specific beneficiary.
    Uses FIFO from Transaction.remaining_amount and creates GeneralDonationAllocation rows.
    Marks beneficiary's help request as fulfilled if requirement is met.
    """
    try:
       
        try:
            amount_to_allocate = Decimal(str(request.data.get("amount", "0")))
        except Exception:
            return Response({"error": "Invalid amount"}, status=400)

        staff_id = request.data.get("staff_id")
        if amount_to_allocate <= 0:
            return Response({"error": "Invalid amount"}, status=400)

        #fetching staff object
        try:
            staff = Staff.objects.get(pk=int(staff_id))  
        except (Staff.DoesNotExist, ValueError):
            return Response({"error": "Staff not found"}, status=404)

        # Fetch beneficiary
        try:
            beneficiary = Beneficiary.objects.get(pk=beneficiary_id)
        except Beneficiary.DoesNotExist:
            return Response({"error": "Beneficiary not found"}, status=404)

        # Fetch latest approved help request
        help_request = (
            HelpRequest.objects
            .filter(beneficiary=beneficiary, status="approved")
            .order_by("-submitted_at")
            .first()
        )
        if not help_request:
            return Response({"error": "No approved help request found"}, status=400)

        # Total general donations available
        total_general = Transaction.objects.filter(
            beneficiary__isnull=True,
            remaining_amount__gt=0
        ).aggregate(total=Sum("remaining_amount"))["total"] or Decimal("0.00")

        if amount_to_allocate > total_general:
            return Response({"error": "Not enough general donations available"}, status=400)

        #  FIFO allocation with deterministic ordering
        general_donations = Transaction.objects.filter(
            beneficiary__isnull=True,
            remaining_amount__gt=0
        ).order_by("transaction_at", "transaction_id")

        remaining_amount = amount_to_allocate

        for txn in general_donations:
            if remaining_amount <= 0:
                break

            txn_rem = Decimal(str(txn.remaining_amount))  # ensure Decimal
            alloc_amount = min(txn_rem, remaining_amount)

            GeneralDonationAllocation.objects.create(
                transaction=txn,
                beneficiary=beneficiary,
                handled_by=staff,
                allocated_amount=alloc_amount
            )

            txn.remaining_amount = txn_rem - alloc_amount
            txn.save(update_fields=["remaining_amount"])

            remaining_amount -= alloc_amount

        #  Update help request status if fully covered
        total_allocated = (
            GeneralDonationAllocation.objects
            .filter(beneficiary=beneficiary)
            .aggregate(total=Sum("allocated_amount"))["total"] or Decimal("0.00")
        )
        if total_allocated >= help_request.money_required:
            help_request.status = "fulfilled"
            help_request.save(update_fields=["status"])

        return Response(
            {"success": f"{amount_to_allocate} allocated to {beneficiary.user.first_name}"},
            status=200
        )

    except Exception as e:
        import traceback
        traceback.print_exc()
        return Response({"error": str(e)}, status=500)









@api_view(["GET"])
def staff_allocation_view(request):
    """
    Staff view:
    - Shows total general donation available
    - Shows beneficiaries with approved (but not fulfilled) help requests
    """
    try:
        # Total remaining general donations
        total_general = Transaction.objects.filter(
            beneficiary__isnull=True
        ).aggregate(total=Sum("remaining_amount"))["total"] or 0

        # Get approved help requests (not yet fulfilled)
        help_requests = HelpRequest.objects.filter(
            status="approved"
        ).select_related("beneficiary__user")

        beneficiaries = [
            {
                "beneficiary_id": hr.beneficiary.beneficiary_id,
                "name": f"{hr.beneficiary.user.first_name} {hr.beneficiary.user.last_name or ''}".strip(),
                "help_request_description": hr.description,
                "help_request_status": hr.status,
                "money_required": float(hr.money_required),
            }
            for hr in help_requests
        ]

        return Response({
            "total_general": float(total_general),
            "beneficiaries": beneficiaries
        }, status=200)

    except Exception as e:
        import traceback
        traceback.print_exc()
        return Response({"error": str(e)}, status=500)




@api_view(["POST"])
def upload_docs(request):
    try:
        user_id = request.data.get("user_id")
        if not user_id:
            return Response({"error": "user_id is required"}, status=400)

        try:
            user = User.objects.get(user_id=user_id)
            if user.role.lower() != "beneficiary":
                return Response({"error": "User is not a beneficiary"}, status=400)

            beneficiary = Beneficiary.objects.get(user=user)
        except (User.DoesNotExist, Beneficiary.DoesNotExist):
            return Response({"error": "Beneficiary not found"}, status=404)

        doc_type = request.data.get("document_type")
        doc_number = request.data.get("document_number")
        document = request.FILES.get("document")

        if not doc_type or not doc_number or not document:
            return Response({"error": "All fields are required"}, status=400)

        saved_path = default_storage.save(f"help_docs/{user_id}_{document.name}", document)

        # update beneficiary record
        beneficiary.document_type = doc_type
        beneficiary.document_number = doc_number
        beneficiary.document_path = saved_path
        beneficiary.verification_status = "pending"  # reset to pending
        beneficiary.save()

        #  return URL
        document_url = request.build_absolute_uri(settings.MEDIA_URL + saved_path)

        return Response(
            {
                "message": "Documents uploaded successfully",
                "document_url": document_url,
            },
            status=200,
        )

    except Exception as e:
        traceback.print_exc()
        return Response({"error": str(e)}, status=500)

@api_view(["GET"])
def current_staff(request):
    """
    Returns the numeric staff_id + user details for logged-in staff.
    """
    user_id = request.session.get("user_id")
    role = request.session.get("role")

    if not user_id or role != "Staff":
        return Response({"error": "Not logged in as staff"}, status=401)

    try:
        staff = Staff.objects.get(user__user_id=user_id)
        data = {
            "staff_id": staff.staff_id,  #  numeric ID
            "user_id": staff.user.user_id,
            "first_name": staff.user.first_name,
            "last_name": staff.user.last_name,
            "phone": staff.user.phone,
            "email": staff.user.email,
        }
        return Response(data, status=200)
    except Staff.DoesNotExist:
        return Response({"error": "Staff not found"}, status=404)



@api_view(["GET"])
def approved_beneficiaries(request):
    """
    Return beneficiaries:
    - Those with Beneficiary.verification_status = "approved"
    - OR those with HelpRequest status in ["approved", "fulfilled"]
    (Unique list, no duplicates)
    """
    try:
        ben_qs = Beneficiary.objects.filter(verification_status="approved").select_related("user")
        hr_qs = Beneficiary.objects.filter(
            help_requests__status__in=["approved", "fulfilled"]
        ).select_related("user")

        beneficiaries = (ben_qs | hr_qs).distinct()

        data = []
        for b in beneficiaries:
            #  Direct donations to this beneficiary
            total_received = (
                Transaction.objects.filter(beneficiary=b).aggregate(total=Sum("transaction_amount"))["total"] or 0
            )

            #  Allocations from general donations
            allocations_received = (
                GeneralDonationAllocation.objects.filter(beneficiary=b).aggregate(total=Sum("allocated_amount"))["total"] or 0
            )

            data.append({
                "beneficiary_id": b.beneficiary_id,
                "name": f"{b.user.first_name} {b.user.last_name or ''}".strip(),
                "phone": b.user.phone,
                "email": b.user.email,
                "help_type": b.category_of_help,
                "total_received": float(total_received) + float(allocations_received),  #  added
            })

        return Response(data, status=200)

    except Exception as e:
        import traceback
        traceback.print_exc()
        return Response({"error": str(e)}, status=500)

# comp

@api_view(["POST"])
def forgot_userid(request):
    """
    Recover User ID using first name + phone number.
    """
    try:
        first_name = request.data.get("name", "").strip()
        phone = request.data.get("phone", "").strip()

        if not first_name or not phone:
            return Response({"error": "First name and phone are required"}, status=400)

        # Match by first_name (case-insensitive) and phone
        user = User.objects.filter(
            first_name__iexact=first_name,
            phone=phone
        ).first()

        if not user:
            return Response({"error": "No matching user found"}, status=404)

        return Response(
            {"message": f"Your User ID is {user.user_id}"},
            status=200
        )

    except Exception as e:
        import traceback
        traceback.print_exc()
        return Response({"error": str(e)}, status=500)


@api_view(["POST"])
def forgot_password(request):
    """
    Reset password using User ID + phone number.
    """
    try:
        user_id = request.data.get("user_id", "").strip()
        phone = request.data.get("phone", "").strip()
        new_password = request.data.get("new_password", "").strip()

        if not user_id or not phone or not new_password:
            return Response({"error": "All fields are required"}, status=400)

        try:
            user = User.objects.get(user_id=user_id, phone=phone)
        except User.DoesNotExist:
            return Response({"error": "User not found or phone does not match"}, status=404)

        
        user.password = new_password
        user.save(update_fields=["password"])

        return Response({"message": "Password reset successfully"}, status=200)

    except Exception as e:
        import traceback
        traceback.print_exc()
        return Response({"error": str(e)}, status=500)
