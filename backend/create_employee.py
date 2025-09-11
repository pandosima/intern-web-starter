#!/usr/bin/env python
import os
import sys
import django

# Add the current directory to Python path
sys.path.append(os.path.dirname(os.path.abspath(__file__)))

# Setup Django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'core.settings.base')
django.setup()

from oauth.models import User
from businesses.models import Employee
from oauth.constants import AccountStatus
from core.settings.base import SUPER_ADMIN_EMAIL

try:
    # Lấy superuser
    user = User.objects.get(email=SUPER_ADMIN_EMAIL)
    
    # Kiểm tra xem đã có Employee chưa
    employee, created = Employee.objects.get_or_create(
        user=user,
        defaults={
            'first_name': 'Admin',
            'last_name': 'User',
            'work_mail': SUPER_ADMIN_EMAIL,
            'personal_mail': SUPER_ADMIN_EMAIL,
            'status': AccountStatus.ACTIVE
        }
    )
    
    # Đảm bảo Employee được kích hoạt
    if employee.status != AccountStatus.ACTIVE:
        employee.status = AccountStatus.ACTIVE
        employee.save()
        print(f'Employee {SUPER_ADMIN_EMAIL} activated')
    
    if created:
        print(f'Employee record created for {SUPER_ADMIN_EMAIL}')
    else:
        print(f'Employee record already exists for {SUPER_ADMIN_EMAIL}')
        
    print(f'Employee ID: {employee.id}')
    print(f'Employee Status: {employee.status}')
    
except User.DoesNotExist:
    print(f'User {SUPER_ADMIN_EMAIL} does not exist!')
except Exception as e:
    print(f'Error: {e}')
