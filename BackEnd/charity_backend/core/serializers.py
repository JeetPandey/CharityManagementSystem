from rest_framework import serializers
from .models import User, Donor, Beneficiary, Staff, Report, Transaction, HelpRequest, GeneralDonationAllocation   
from .utils import generate_unique_user_id
from django.db.models import Sum
from django.conf import settings


class UserSerializer(serializers.ModelSerializer):
    password = serializers.CharField(write_only=True)

    class Meta:
        model = User
        fields = [
            "user_id", "first_name", "mid_name", "last_name",
            "phone", "email", "gender", "age", "role",
            "state", "city", "area", "pin", "created_at",
            "password"
        ]
        read_only_fields = ["user_id", "created_at"]

    def create(self, validated_data):
        # Generate a unique user_id
        first_name = validated_data.get("first_name", "")
        phone = validated_data.get("phone", "")
        validated_data["user_id"] = generate_unique_user_id(first_name, phone)

        #  todo: Hash the password before saving in production
        return super().create(validated_data)


class DonorSerializer(serializers.ModelSerializer):
    user = UserSerializer(read_only=True)  # shows donor’s basic info
    total_donated = serializers.SerializerMethodField()  

    class Meta:
        model = Donor
        fields = ["donor_id", "user", "occupation", "total_donated"]

    def get_total_donated(self, obj):
        from django.db.models import Sum
        total = Transaction.objects.filter(donor=obj).aggregate(total=Sum("transaction_amount"))["total"]
        return float(total or 0)



class BeneficiarySerializer(serializers.ModelSerializer):
    user = UserSerializer(read_only=True)  # show beneficiary’s basic info
    phone = serializers.CharField(source="user.phone", read_only=True)

    class Meta:
        model = Beneficiary
        fields = [
            "beneficiary_id", "user","phone","category_of_help",
            "amount_allocated", "beneficiated_at",
            "verification_status", "verification_date"
        ]


class StaffSerializer(serializers.ModelSerializer):
    user = UserSerializer(read_only=True)  # show staff’s basic info

    class Meta:
        model = Staff
        fields = ["staff_id", "user", "qualification", "date_of_join"]


class ReportSerializer(serializers.ModelSerializer):
    staff_name = serializers.CharField(source="staff.user.first_name", read_only=True)
    transaction_id = serializers.IntegerField(source="transaction.transaction_id", read_only=True)
    transaction_amount = serializers.DecimalField(
        source="transaction.transaction_amount",
        max_digits=10,
        decimal_places=2,
        read_only=True
    )

    class Meta:
        model = Report
        fields = ["report_id", "report_category", "created_at", "staff_name", "transaction_id", "transaction_amount"]

class AllocationSerializer(serializers.ModelSerializer):
    beneficiary_name = serializers.CharField(source="beneficiary.user.first_name", read_only=True)
    handled_by_name = serializers.CharField(source="handled_by.user.first_name", read_only=True)

    class Meta:
        model = GeneralDonationAllocation
        fields = ["allocated_amount", "allocated_at", "beneficiary_name", "handled_by_name"]


					 

class TransactionSerializer(serializers.ModelSerializer):
    donor_name = serializers.CharField(source="donor.user.first_name", read_only=True)
											 
    beneficiary_name = serializers.CharField(source="beneficiary.user.first_name", read_only=True, default=None)
	 

    donor_ack_no = serializers.CharField(write_only=True, required=True)
    donation_category = serializers.CharField(read_only=True)  

    beneficiary = serializers.PrimaryKeyRelatedField(
        queryset=Beneficiary.objects.all(),
        required=False,
        allow_null=True
    )

    allocations = AllocationSerializer(many=True, read_only=True)

    class Meta:
        model = Transaction
        fields = [
            "transaction_id",
            "transaction_amount",
            "transaction_at",
            "transaction_mode",
            "donor_name",
            "beneficiary_name",
            "donation_category",   
            "donor",
            "beneficiary",
            "donor_ack_no",
            "allocations",
        ]
        extra_kwargs = {
            "donor": {"write_only": True},
        }

    def validate(self, attrs):
        beneficiary = attrs.get("beneficiary")

								   
        if beneficiary:
            # Beneficiary-specific donation
            attrs["_donation_category"] = beneficiary.category_of_help
        else:
            # General donation -> set category as "General"
            attrs["_donation_category"] = "General"

        amount = attrs.get("transaction_amount")
        if amount is None or float(amount) <= 0:
            raise serializers.ValidationError({"transaction_amount": "Must be greater than 0."})

        return attrs

    def create(self, validated_data):
        
        donation_category = validated_data.pop("_donation_category", None)

        
        instance = super().create(validated_data)

        
        if donation_category:
            instance.donation_category = donation_category
            instance.save(update_fields=["donation_category"])

        return instance








class HelpRequestSerializer(serializers.ModelSerializer):
    beneficiary_name = serializers.CharField(source="beneficiary.user.first_name", read_only=True)
    verified_by_name = serializers.CharField(
        source="verified_by.user.first_name",
        read_only=True,
        default=None
    )
    document_url = serializers.SerializerMethodField()  

    class Meta:
        model = HelpRequest
        fields = [
            "request_id",
            "beneficiary",
            "beneficiary_name",
            "category_of_help",
            "description",
            "money_required",
            "document",
            "document_url",   
            "status",
            "submitted_at",
            "verified_by",
            "verified_by_name",
            "verification_date"
        ]

    def get_document_url(self, obj):
        request = self.context.get('request')
        if obj.document:
            if request:
                return request.build_absolute_uri(obj.document.url)
            else:
                return f"{settings.MEDIA_URL}{obj.document.name}"
        return None

# serializers.py

class DonationHistorySerializer(serializers.ModelSerializer):
    donor_name = serializers.CharField(source="donor.user.first_name", read_only=True)
    beneficiary_name = serializers.CharField(source="beneficiary.user.first_name", read_only=True, default=None)
    handled_by_name = serializers.CharField(source="handled_by.user.first_name", read_only=True, default=None)
    help_request_description = serializers.SerializerMethodField()

    # NEW: track allocation status for general donations
    allocated_amount = serializers.SerializerMethodField()
    remaining_balance = serializers.SerializerMethodField()

    class Meta:
        model = Transaction
        fields = [
            "transaction_id",
            "transaction_amount",
            "transaction_at",
            "donor_name",
            "beneficiary_name",
            "handled_by_name",
            "help_request_description",
            "allocated_amount",     
            "remaining_balance",   
        ]

    def get_help_request_description(self, obj):
        # Show latest approved help request of the beneficiary
        if obj.beneficiary:
            request = obj.beneficiary.help_requests.filter(
                status__in=["approved", "fulfilled"]
            ).order_by("-submitted_at").first()
            if request:
                return request.description
        return None

    def get_allocated_amount(self, obj):
        """
        For general donations: sum of amounts already allocated
        via transactions handled by staff using this donor's contribution.
        """
        if obj.beneficiary is None:  # means it was a general donation
            return float(obj.allocations.aggregate(
                total=models.Sum("allocated_amount")
            )["total"] or 0)
        return None

    def get_remaining_balance(self, obj):
        """
        For general donations: donation - allocated.
        """
        if obj.beneficiary is None:  # general donation
            allocated = self.get_allocated_amount(obj) or 0
            return float(obj.transaction_amount) - allocated
        return None


# comp