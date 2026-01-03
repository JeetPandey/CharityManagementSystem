from django.contrib import admin
from .models import User,Donor,Staff,Transaction,Beneficiary,Report

# Register your models here.
admin.site.register(User)
admin.site.register(Donor)
admin.site.register(Beneficiary)
admin.site.register(Staff)
admin.site.register(Transaction)
admin.site.register(Report)
