from django.urls import path, include
from rest_framework.routers import DefaultRouter
from .views import (
    UserViewSet, DonorViewSet, BeneficiaryViewSet,
    StaffViewSet, TransactionViewSet, ReportViewSet,
    register_user, login_user, list_beneficiaries,
    update_beneficiary_status, beneficiary_details,
    logout_user,beneficiary_profile,submit_help_request,
    beneficiary_transactions,check_session,staff_list_help_requests,
    verify_help_request,donor_transactions,donor_donation_history,
    approved_help_requests,current_donor,staff_allocate_general,
    staff_allocation_view,upload_docs,current_staff,
    approved_beneficiaries,forgot_userid,forgot_password,    

)

# DRF router
router = DefaultRouter()
router.register(r'users', UserViewSet)
router.register(r'donors', DonorViewSet)
router.register(r'beneficiaries', BeneficiaryViewSet)
router.register(r'staff', StaffViewSet)
router.register(r'transactions', TransactionViewSet)
router.register(r'reports', ReportViewSet)

urlpatterns = [
    # Custom endpoints first (before router)
    
    path("register/", register_user, name="register_user"),
    path("login/", login_user, name="login"),
    path("beneficiaries/list/", list_beneficiaries, name="list-beneficiaries"),
    path("beneficiaries/<int:beneficiary_id>/", beneficiary_details, name="beneficiary_details"),
    path("beneficiaries/<int:beneficiary_id>/update/", update_beneficiary_status, name="update-beneficiary"),
    path("beneficiary_profile/<str:user_id>/", beneficiary_profile, name="beneficiary-profile"),
    path("logout/", logout_user, name="logout_user"),
    path("help-request/", submit_help_request, name="submit-help-request"),
    path("transactions/beneficiary/<str:user_id>/", beneficiary_transactions, name="beneficiary-transactions"),
    path("check-session/", check_session, name="check_session"),
    path("help-requests/staff/", staff_list_help_requests, name="staff-help-requests"),
    path("help-requests/<int:request_id>/verify/", verify_help_request, name="verify-help-request"),
    path("transactions/donor/<int:donor_id>/", donor_transactions, name="donor-transactions"),
    # For staff/admin (optional later can remove)
    path("donors/<int:donor_id>/history/", donor_donation_history, name="donor-donation-history"),
    # For logged-in donor using session
    path("donor/current/history/", donor_donation_history, name="current_donor_history"),
    path("help_requests/approved/", approved_help_requests, name="approved-help-requests"),
    path("donor/current/", current_donor, name="current-donor"),
    #Staff allocates general donations to a beneficiary
    path("staff/allocate-general/<int:beneficiary_id>/", staff_allocate_general, name="staff_allocate_general"),
    
    path("staff/allocation-view/", staff_allocation_view, name="staff_allocation_view"),
    path("beneficiaries/upload-docs/", upload_docs, name="upload_docs"),
    path("staff/current/", current_staff, name="current-staff"),
    path("beneficiaries/approved/", approved_beneficiaries, name="approved_beneficiaries"),
    path("forgot-userid/", forgot_userid, name="forgot_userid"),
    path("forgot-password/", forgot_password, name="forgot_password"),




    
    # Include router at the end
    path("", include(router.urls)),
]
