from django.contrib.auth import get_user_model
from hr.models import Employee, Role, EmployeeRole
from django.utils import timezone
from datetime import date, timedelta
import random

User = get_user_model()

# Create roles first
print("Creating roles...")
roles_data = [
    {'name': 'Administrator', 'description': 'System administrator', 'role_type': 'admin'},
    {'name': 'HR Manager', 'description': 'Human Resources manager', 'role_type': 'hr'},
    {'name': 'Department Manager', 'description': 'Manager of department', 'role_type': 'manager'},
    {'name': 'Senior Developer', 'description': 'Senior software developer', 'role_type': 'employee'},
    {'name': 'Junior Developer', 'description': 'Junior software developer', 'role_type': 'employee'},
    {'name': 'Finance Officer', 'description': 'Financial operations', 'role_type': 'finance'},
    {'name': 'IT Support', 'description': 'IT support specialist', 'role_type': 'it'},
    {'name': 'Sales Representative', 'description': 'Sales team member', 'role_type': 'sales'},
]

created_roles = []
for role_data in roles_data:
    role, created = Role.objects.get_or_create(
        name=role_data['name'],
        defaults={**role_data, 'permissions': ['read', 'write'], 'is_active': True}
    )
    created_roles.append(role)
    print(f"Role: {role.name} - {'Created' if created else 'Exists'}")

# Create employees
print("\nCreating employees...")
departments = ['Engineering', 'HR', 'Finance', 'Sales', 'IT']
positions = ['Developer', 'Manager', 'Analyst', 'Specialist', 'Officer']

for i in range(1, 11):
    email = f"employee{i:02d}@company.com"
    
    # Create User
    user, user_created = User.objects.get_or_create(
        email=email,
        defaults={
            'first_name': f"Employee{i}",
            'last_name': "Lastname",
            'is_staff': False,
            'active': True
        }
    )
    
    if user_created:
        user.set_password('password123')
        user.save()
    
    # Create Employee
    employee, emp_created = Employee.objects.get_or_create(
        employee_id=f"EMP{i:03d}",
        defaults={
            'user': user,
            'first_name': f"Employee{i}",
            'last_name': "Lastname",
            'email': email,
            'phone': f"09{random.randint(10000000, 99999999)}",
            'gender': random.choice(['M', 'F']),
            'date_of_birth': date(1990, random.randint(1, 12), random.randint(1, 28)),
            'hire_date': timezone.now().date() - timedelta(days=random.randint(30, 500)),
            'position': random.choice(positions),
            'department': random.choice(departments),
            'salary': random.randint(15000000, 40000000),
            'status': 'active',
            'address': f"Address {i}, Ho Chi Minh City",
            'emergency_contact_name': f"Contact{i}",
            'emergency_contact_phone': f"09{random.randint(10000000, 99999999)}"
        }
    )
    
    print(f"Employee: {employee.employee_id} - {employee.full_name} - {'Created' if emp_created else 'Exists'}")
    
    # Assign role
    if emp_created and created_roles:
        role = random.choice(created_roles)
        emp_role, role_created = EmployeeRole.objects.get_or_create(
            employee=employee,
            role=role,
            defaults={'is_primary': True}
        )
        if role_created:
            print(f"  Assigned role: {role.name}")

print(f"\nSummary:")
print(f"Total Roles: {Role.objects.count()}")
print(f"Total Employees: {Employee.objects.count()}")
print(f"Total Employee Roles: {EmployeeRole.objects.count()}")
