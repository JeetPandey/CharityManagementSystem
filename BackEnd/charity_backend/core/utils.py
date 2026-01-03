import random
from django.utils.text import slugify
from .models import User

def generate_unique_user_id(first_name, phone):
    """
    Generate a unique user_id like: first3letters + last4digits of phone
    
    """
    prefix = slugify(first_name[:3]).capitalize()
    suffix = phone[-4:] if phone else str(random.randint(1000, 9999))
    base_user_id = f"{prefix}{suffix}"

    # Ensure uniqueness
    user_id = base_user_id
    counter = 1
    while User.objects.filter(user_id=user_id).exists():
        user_id = f"{base_user_id}{counter:02d}"  
        counter += 1

    return user_id
