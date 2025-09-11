from django.contrib import admin
from .models import Employee, Role, EmployeeRole

@admin.register(Employee)
class EmployeeAdmin(admin.ModelAdmin):
    list_display = ['employee_id', 'full_name', 'email', 'position', 'department', 'status', 'hire_date']
    list_filter = ['status', 'department', 'position']
    search_fields = ['employee_id', 'first_name', 'last_name', 'email']
    readonly_fields = ['id', 'created_at', 'updated_at']

@admin.register(Role)
class RoleAdmin(admin.ModelAdmin):
    list_display = ['name', 'role_type', 'is_active', 'created_at']
    list_filter = ['role_type', 'is_active']
    search_fields = ['name', 'description']
    readonly_fields = ['id', 'created_at', 'updated_at']

@admin.register(EmployeeRole)
class EmployeeRoleAdmin(admin.ModelAdmin):
    list_display = ['employee', 'role', 'assigned_date', 'is_primary']
    list_filter = ['role', 'is_primary', 'assigned_date']
    readonly_fields = ['id', 'created_at', 'updated_at']
