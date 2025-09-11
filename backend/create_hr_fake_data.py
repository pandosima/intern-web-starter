#!/usr/bin/env python
"""
Script to create fake data for HR module
Run this with: python manage.py shell < create_hr_fake_data.py
"""

import os
import sys
import django
from django.contrib.auth.models import User
from django.utils import timezone
from datetime import date, timedelta
import random

# Setup Django environment
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'simple_settings')
django.setup()

from hr.models import Employee, Role, EmployeeRole

def create_fake_roles():
    """Create fake roles"""
    roles_data = [
        {
            'name': 'Administrator',
            'description': 'System administrator with full access',
            'role_type': 'admin',
            'permissions': ['read', 'write', 'delete', 'admin'],
            'is_active': True
        },
        {
            'name': 'HR Manager', 
            'description': 'Human Resources manager',
            'role_type': 'hr',
            'permissions': ['read', 'write', 'hr_manage'],
            'is_active': True
        },
        {
            'name': 'Department Manager',
            'description': 'Manager of a department', 
            'role_type': 'manager',
            'permissions': ['read', 'write', 'manage_team'],
            'is_active': True
        },
        {
            'name': 'Senior Developer',
            'description': 'Senior software developer',
            'role_type': 'employee',
            'permissions': ['read', 'write', 'code_review'],
            'is_active': True
        },
        {
            'name': 'Junior Developer',
            'description': 'Junior software developer',
            'role_type': 'employee', 
            'permissions': ['read', 'write'],
            'is_active': True
        },
        {
            'name': 'Finance Officer',
            'description': 'Financial operations officer',
            'role_type': 'finance',
            'permissions': ['read', 'write', 'finance'],
            'is_active': True
        },
        {
            'name': 'IT Support',
            'description': 'IT support specialist',
            'role_type': 'it',
            'permissions': ['read', 'write', 'it_support'],
            'is_active': True
        },
        {
            'name': 'Sales Representative',
            'description': 'Sales team member',
            'role_type': 'sales',
            'permissions': ['read', 'write', 'sales'],
            'is_active': True
        },
        {
            'name': 'Marketing Specialist',
            'description': 'Marketing team specialist',
            'role_type': 'marketing',
            'permissions': ['read', 'write', 'marketing'],
            'is_active': True
        },
        {
            'name': 'Intern',
            'description': 'Company intern',
            'role_type': 'employee',
            'permissions': ['read'],
            'is_active': True
        }
    ]
    
    created_roles = []
    for role_data in roles_data:
        role, created = Role.objects.get_or_create(
            name=role_data['name'],
            defaults=role_data
        )
        if created:
            print(f"Created role: {role.name}")
        else:
            print(f"Role already exists: {role.name}")
        created_roles.append(role)
    
    return created_roles

def create_fake_employees():
    """Create fake employees"""
    departments = [
        'Engineering', 'Human Resources', 'Finance', 'Marketing', 
        'Sales', 'IT Support', 'Operations', 'Product Management'
    ]
    
    positions = [
        'Software Engineer', 'Senior Developer', 'Team Lead', 'Project Manager',
        'HR Specialist', 'HR Manager', 'Financial Analyst', 'Accountant',
        'Marketing Manager', 'Content Creator', 'Sales Representative', 'Sales Manager',
        'IT Support Specialist', 'System Administrator', 'DevOps Engineer',
        'Product Manager', 'UX Designer', 'Data Analyst', 'Intern'
    ]
    
    first_names = [
        'Nguyen', 'Tran', 'Le', 'Pham', 'Hoang', 'Phan', 'Vu', 'Dang', 'Bui', 'Do',
        'Ho', 'Ngo', 'Duong', 'Ly', 'Mai', 'Lam', 'Vo', 'Truong', 'Dinh', 'Ta'
    ]
    
    last_names = [
        'Van Anh', 'Thi Mai', 'Van Duc', 'Thi Lan', 'Van Minh', 'Thi Hong', 
        'Van Tuan', 'Thi Linh', 'Van Hieu', 'Thi Nga', 'Van Khai', 'Thi Thao',
        'Van Phong', 'Thi My', 'Van Cuong', 'Thi Yen', 'Van Thanh', 'Thi Thu'
    ]
    
    created_employees = []
    
    for i in range(1, 21):  # Create 20 fake employees
        first_name = random.choice(first_names)
        last_name = random.choice(last_names)
        username = f"employee{i:02d}"
        email = f"{username}@company.com"
        employee_id = f"EMP{i:03d}"
        
        # Create User first
        user, user_created = User.objects.get_or_create(
            username=username,
            defaults={
                'email': email,
                'first_name': first_name,
                'last_name': last_name,
                'is_active': True
            }
        )
        
        if user_created:
            user.set_password('password123')
            user.save()
            print(f"Created user: {username}")
        
        # Create Employee
        hire_date = timezone.now().date() - timedelta(days=random.randint(30, 1000))
        birth_date = date(
            random.randint(1980, 2000),
            random.randint(1, 12), 
            random.randint(1, 28)
        )
        
        employee_data = {
            'user': user,
            'employee_id': employee_id,
            'first_name': first_name,
            'last_name': last_name,
            'email': email,
            'phone': f"09{random.randint(10000000, 99999999)}",
            'gender': random.choice(['M', 'F']),
            'date_of_birth': birth_date,
            'hire_date': hire_date,
            'position': random.choice(positions),
            'department': random.choice(departments),
            'salary': random.randint(10000000, 50000000),  # VND
            'status': random.choice(['active', 'active', 'active', 'on_leave']),  # Most active
            'address': f"{random.randint(1, 999)} {random.choice(['Nguyen Trai', 'Le Duan', 'Hai Ba Trung', 'Tran Hung Dao'])} Street, Ho Chi Minh City",
            'emergency_contact_name': f"{random.choice(first_names)} {random.choice(last_names)}",
            'emergency_contact_phone': f"09{random.randint(10000000, 99999999)}"
        }
        
        employee, created = Employee.objects.get_or_create(
            employee_id=employee_id,
            defaults=employee_data
        )
        
        if created:
            print(f"Created employee: {employee.employee_id} - {employee.full_name}")
        else:
            print(f"Employee already exists: {employee.employee_id}")
        
        created_employees.append(employee)
    
    return created_employees

def assign_roles_to_employees(employees, roles):
    """Assign roles to employees"""
    for employee in employees:
        # Each employee gets 1-2 roles
        num_roles = random.randint(1, 2)
        assigned_roles = random.sample(roles, num_roles)
        
        for i, role in enumerate(assigned_roles):
            employee_role, created = EmployeeRole.objects.get_or_create(
                employee=employee,
                role=role,
                defaults={
                    'is_primary': i == 0  # First role is primary
                }
            )
            
            if created:
                print(f"Assigned role {role.name} to {employee.full_name}")

def assign_managers():
    """Assign managers to some employees"""
    employees = list(Employee.objects.all())
    managers = employees[:5]  # First 5 employees are managers
    
    for employee in employees[5:]:  # Rest are subordinates
        manager = random.choice(managers)
        employee.manager = manager
        employee.save()
        print(f"Assigned {manager.full_name} as manager of {employee.full_name}")

def main():
    print("Creating fake HR data...")
    
    # Create roles
    print("\n1. Creating roles...")
    roles = create_fake_roles()
    
    # Create employees  
    print("\n2. Creating employees...")
    employees = create_fake_employees()
    
    # Assign roles to employees
    print("\n3. Assigning roles to employees...")
    assign_roles_to_employees(employees, roles)
    
    # Assign managers
    print("\n4. Assigning managers...")
    assign_managers()
    
    print(f"\nFake data creation completed!")
    print(f"Created {Role.objects.count()} roles")
    print(f"Created {Employee.objects.count()} employees")
    print(f"Created {EmployeeRole.objects.count()} employee-role assignments")

if __name__ == "__main__":
    main()
