from django.db import models


class User(models.Model):
    user_id = models.CharField(unique=True, max_length=10)
    password = models.CharField(max_length=128)  
    first_name = models.CharField(max_length=100)
    mid_name = models.CharField(max_length=100, blank=True, null=True)
    last_name = models.CharField(max_length=100, blank=True, null=True)
    phone = models.CharField(max_length=15)
    email = models.CharField(max_length=100, blank=True, null=True)   
    gender = models.CharField(max_length=6, blank=True, null=True)
    age = models.IntegerField(blank=True, null=True)
    role = models.CharField(max_length=20)  # donor, beneficiary, staff
    state = models.CharField(max_length=50, blank=True, null=True)
    city = models.CharField(max_length=50, blank=True, null=True)
    area = models.CharField(max_length=50, blank=True, null=True)
    pin = models.CharField(max_length=10, blank=True, null=True)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = 'users'
        managed = False  # keep False because managing DB with Workbench

    def __str__(self):
        return f"{self.user_id} ({self.role})"


class Beneficiary(models.Model):
    beneficiary_id = models.AutoField(primary_key=True)
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    CATEGORY_CHOICES = [
        ('education', 'Education'),
        ('medical', 'Medical'),
    ]
    category_of_help = models.CharField(max_length=20,choices=CATEGORY_CHOICES)  # education,medical
    amount_allocated = models.DecimalField(max_digits=10, decimal_places=2, default=0.00)
    mode_of_amount = models.CharField(max_length=50, blank=True, null=True)
    beneficiated_at = models.DateTimeField(auto_now_add=True)
    DOCUMENT_CHOICES = [
        ('aadhar', 'Aadhar'),
        ('pan', 'PAN'),
    ]
    document_type = models.CharField(max_length=20,choices=DOCUMENT_CHOICES)  # aadhar, pan
    document_number = models.CharField(max_length=50)
    document_path = models.CharField(max_length=255, blank=True, null=True)
    VERIFICATION_CHOICES = [
        ('pending', 'Pending'),
        ('approved', 'Approved'),
        ('rejected', 'Rejected'),
    ]

    verification_status = models.CharField(max_length=20,choices=VERIFICATION_CHOICES, default="pending")
    verification_date = models.DateTimeField(blank=True, null=True)
    verified_by = models.ForeignKey('Staff',               # references the Staff model
        to_field='staff_id',   # references staff_id column in Staff table
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        db_column='verified_by') # maps to existing MySQL column

    class Meta:
        db_table = 'beneficiaries'
        managed = False

    def __str__(self):
        return f"Beneficiary {self.user.user_id} ({self.category_of_help})"


class Donor(models.Model):
    donor_id = models.AutoField(primary_key=True)
    user = models.ForeignKey(User, models.DO_NOTHING)
    occupation = models.CharField(max_length=100)
    # donation_type = models.CharField(max_length=50)  
    # donation_amount = models.DecimalField(max_digits=10, decimal_places=2)
    # mode_of_amount = models.CharField(max_length=50, blank=True, null=True)
    # donation_at = models.DateTimeField(blank=True, null=True)

    class Meta:
        db_table = 'donors'
        managed = False

    def __str__(self):
        return f"Donor {self.user.user_id}"


class Staff(models.Model):
    staff_id = models.AutoField(primary_key=True)
    user = models.ForeignKey(User, models.DO_NOTHING)
    qualification = models.CharField(max_length=100)
    date_of_join = models.DateField()

    class Meta:
        db_table = 'staff'
        managed = False

    def __str__(self):
        return f"Staff {self.user.user_id}"


class Transaction(models.Model):
    transaction_id = models.AutoField(primary_key=True)
    beneficiary = models.ForeignKey(
        'Beneficiary',
        models.DO_NOTHING,
        db_column='beneficiary_id',
        blank=True,
        null=True
    )
    donor = models.ForeignKey(
        'Donor',
        models.DO_NOTHING,
        db_column='donor_id',
        null=False,
        blank=False
    )
    transaction_amount = models.DecimalField(max_digits=10, decimal_places=2)
    remaining_amount = models.DecimalField(max_digits=10, decimal_places=2, default=0.0)  
    transaction_at = models.DateTimeField(auto_now_add=True)
    transaction_mode = models.CharField(max_length=50, blank=True, null=True)
    donation_category = models.CharField(max_length=100, default='general')
    donor_ack_no = models.CharField(max_length=100, blank=True, null=True)
    donor_ack_at = models.DateTimeField(blank=True, null=True)
    handled_by = models.ForeignKey(
        'Staff',
        models.DO_NOTHING,
        db_column='handled_by', 
        blank=True,
        null=True
    )

    class Meta:
        db_table = 'transactions'
        managed = False

    def save(self, *args, **kwargs):
        if not self.remaining_amount:  # handles None or 0
            self.remaining_amount = self.transaction_amount
        super().save(*args, **kwargs)


    def __str__(self):
        return f"Txn {self.transaction_id}: Donor {self.donor} -> Beneficiary {self.beneficiary}"

class Report(models.Model):
    report_id = models.AutoField(primary_key=True)
    staff = models.ForeignKey(     
        'Staff',
        to_field='staff_id',        #  matches Staff.staff_id
        db_column='staff_id',       #  uses the existing column
        on_delete=models.DO_NOTHING)
    transaction = models.ForeignKey( 
        'Transaction',
        to_field='transaction_id',  #  match Transaction.transaction_id
        db_column='transaction_id', #  uses the existing column
        on_delete=models.DO_NOTHING)
    REPORT_CHOICES=[
        ('education', 'Education'),
        ('medical', 'Medical'),
    ]
    report_category = models.CharField(max_length=50, choices = REPORT_CHOICES)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = 'reports'
        managed = False

    def __str__(self):
        return f"Report {self.report_id} ({self.report_category})"


from django.db import models

class HelpRequest(models.Model):
    request_id = models.AutoField(primary_key=True)
    beneficiary = models.ForeignKey(
        'Beneficiary',
        on_delete=models.CASCADE,
        related_name='help_requests'
    )

    CATEGORY_CHOICES = [
        ('education', 'Education'),
        ('medical', 'Medical'),
    ]
    category_of_help = models.CharField(max_length=20, choices=CATEGORY_CHOICES)

    description = models.TextField()
    money_required = models.DecimalField(max_digits=10, decimal_places=2)
    document = models.FileField(upload_to='help_docs/', blank=True, null=True)

    STATUS_CHOICES = [
        ('pending', 'Pending'),
        ('approved', 'Approved'),
        ('rejected', 'Rejected'),
        ('fulfilled', 'Fulfilled'),
    ]
    status = models.CharField(max_length=20, choices=STATUS_CHOICES, default='pending')

    submitted_at = models.DateTimeField(auto_now_add=True)

    verified_by = models.ForeignKey(
        'Staff',
        null=True,
        blank=True,
        on_delete=models.SET_NULL,
        db_column='verified_by',
        related_name='verified_help_requests',
    )
    verification_date = models.DateTimeField(null=True, blank=True)

    class Meta:
        db_table = 'help_requests'
        managed = False  

    def __str__(self):
        return f"Request {self.request_id} ({self.category_of_help})"


class GeneralDonationAllocation(models.Model):
    allocation_id = models.AutoField(primary_key=True)

    # Linked to the donor’s original general donation
    transaction = models.ForeignKey(
        'Transaction',
        on_delete=models.CASCADE,
        related_name='allocations'
    )

    # Beneficiary who received this portion
    beneficiary = models.ForeignKey(
        'Beneficiary',
        on_delete=models.CASCADE,
        related_name='received_allocations'
    )

    # Staff who allocated it
    handled_by = models.ForeignKey(
        'Staff',
        on_delete=models.SET_NULL,
        null=True,
        blank=True
    )

    # Amount allocated
    allocated_amount = models.DecimalField(max_digits=10, decimal_places=2)

    allocated_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = "general_donation_allocations"
        managed = False  

    def __str__(self):
        return f"Alloc {self.allocated_amount} from Txn {self.transaction.transaction_id} -> Ben {self.beneficiary.beneficiary_id}"

