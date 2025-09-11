#!/usr/bin/env python
import os
import sys
import django

# Setup Django
sys.path.append('/Users/nguyen/Downloads/CDCN/intern-web-starter/backend')
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'core.settings.base')
django.setup()

from oauth.models import User
from django.contrib.auth.hashers import make_password
from core.settings.base import SECRET_KEY, SUPER_ADMIN_EMAIL, SUPER_ADMIN_PASSWORD

def create_superuser():
    try:
        # Tạo hoặc cập nhật superuser
        user, created = User.objects.get_or_create(
            email=SUPER_ADMIN_EMAIL,
            defaults={
                'is_staff': True,
                'is_superuser': True,
                'active': True,
                'password': make_password(SUPER_ADMIN_PASSWORD, salt=SECRET_KEY)
            }
        )
        
        if not created:
            user.password = make_password(SUPER_ADMIN_PASSWORD, salt=SECRET_KEY)
            user.is_staff = True
            user.is_superuser = True
            user.active = True
            user.save()
        
        print(f'Superuser {SUPER_ADMIN_EMAIL} {"created" if created else "updated"} successfully!')
        print(f'Email: {SUPER_ADMIN_EMAIL}')
        print(f'Password: {SUPER_ADMIN_PASSWORD}')
        
    except Exception as e:
        print(f'Error: {e}')

if __name__ == '__main__':
    create_superuser()
