from django.http import JsonResponse
from django.views.decorators.csrf import csrf_exempt
from hr.models import Employee, Role, EmployeeRole

@csrf_exempt
def test_employees(request):
    employees = []
    for emp in Employee.objects.all():
        employees.append({
            'id': str(emp.id),
            'employee_id': emp.employee_id,
            'full_name': emp.full_name,
            'email': emp.email,
            'position': emp.position,
            'department': emp.department,
            'status': emp.status,
            'hire_date': emp.hire_date.isoformat() if emp.hire_date else None,
        })
    
    return JsonResponse({
        'results': employees,
        'count': len(employees)
    })

@csrf_exempt
def test_roles(request):
    roles = []
    for role in Role.objects.all():
        roles.append({
            'id': str(role.id),
            'name': role.name,
            'description': role.description,
            'role_type': role.role_type,
            'is_active': role.is_active,
            'employees_count': role.employees.count()
        })
    
    return JsonResponse({
        'results': roles,
        'count': len(roles)
    })
