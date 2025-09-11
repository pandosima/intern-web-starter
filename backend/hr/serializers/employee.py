from rest_framework import serializers
from django.contrib.auth import get_user_model
from hr.models import Employee

User = get_user_model()


class EmployeeSerializer(serializers.ModelSerializer):
    full_name = serializers.ReadOnlyField()
    user_email = serializers.CharField(source='user.email', read_only=True)
    
    class Meta:
        model = Employee
        fields = [
            'id', 'employee_id', 'first_name', 'last_name', 'full_name',
            'email', 'phone', 'gender', 'date_of_birth', 'hire_date',
            'position', 'department', 'salary', 'status', 'manager',
            'address', 'emergency_contact_name', 'emergency_contact_phone',
            'user_email', 'created_at', 'updated_at'
        ]
        read_only_fields = ['id', 'created_at', 'updated_at']


class EmployeeCreateSerializer(serializers.ModelSerializer):
    user_email = serializers.EmailField(write_only=True)
    password = serializers.CharField(write_only=True, min_length=8)
    
    class Meta:
        model = Employee
        fields = [
            'employee_id', 'first_name', 'last_name', 'email', 'phone',
            'gender', 'date_of_birth', 'hire_date', 'position', 'department',
            'salary', 'status', 'manager', 'address', 'emergency_contact_name',
            'emergency_contact_phone', 'user_email', 'password'
        ]
    
    def create(self, validated_data):
        user_email = validated_data.pop('user_email')
        password = validated_data.pop('password')
        
        # Create User
        user = User.objects.create_user(
            email=user_email,
            password=password,
            first_name=validated_data['first_name'],
            last_name=validated_data['last_name']
        )
        
        # Create Employee
        employee = Employee.objects.create(user=user, **validated_data)
        return employee


class EmployeeListSerializer(serializers.ModelSerializer):
    full_name = serializers.ReadOnlyField()
    
    class Meta:
        model = Employee
        fields = [
            'id', 'employee_id', 'full_name', 'email', 'position',
            'department', 'status', 'hire_date'
        ]
