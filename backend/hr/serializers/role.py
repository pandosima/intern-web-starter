from rest_framework import serializers
from hr.models import Role, EmployeeRole


class RoleSerializer(serializers.ModelSerializer):
    employees_count = serializers.SerializerMethodField()
    
    class Meta:
        model = Role
        fields = [
            'id', 'name', 'description', 'role_type', 'permissions',
            'is_active', 'employees_count', 'created_at', 'updated_at'
        ]
        read_only_fields = ['id', 'created_at', 'updated_at']
    
    def get_employees_count(self, obj):
        return obj.employees.count()


class EmployeeRoleSerializer(serializers.ModelSerializer):
    employee_name = serializers.CharField(source='employee.full_name', read_only=True)
    role_name = serializers.CharField(source='role.name', read_only=True)
    
    class Meta:
        model = EmployeeRole
        fields = [
            'id', 'employee', 'role', 'assigned_date', 'is_primary',
            'employee_name', 'role_name', 'created_at', 'updated_at'
        ]
        read_only_fields = ['id', 'created_at', 'updated_at']


class RoleListSerializer(serializers.ModelSerializer):
    employees_count = serializers.SerializerMethodField()
    
    class Meta:
        model = Role
        fields = ['id', 'name', 'role_type', 'is_active', 'employees_count']
    
    def get_employees_count(self, obj):
        return obj.employees.count()
