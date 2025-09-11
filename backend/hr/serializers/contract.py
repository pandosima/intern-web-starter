from rest_framework import serializers
from ..models import Contract
from businesses.serializers import EmployeeSerializer


class ContractSerializer(serializers.ModelSerializer):
    """Serializer for Contract model"""
    
    employee_name = serializers.CharField(source='employee.full_name', read_only=True)
    employee_email = serializers.CharField(source='employee.work_mail', read_only=True)
    approved_by_name = serializers.CharField(source='approved_by.full_name', read_only=True)
    is_active = serializers.BooleanField(read_only=True)
    duration_days = serializers.IntegerField(read_only=True)
    
    class Meta:
        model = Contract
        fields = [
            'id',
            'contract_number',
            'employee',
            'employee_name',
            'employee_email',
            'contract_type',
            'position',
            'department',
            'start_date',
            'end_date',
            'basic_salary',
            'currency',
            'status',
            'probation_period',
            'working_hours',
            'benefits',
            'notes',
            'approved_by',
            'approved_by_name',
            'approved_at',
            'is_active',
            'duration_days',
            'created_at',
            'updated_at'
        ]
        read_only_fields = ['contract_number', 'created_at', 'updated_at']
    
    def validate(self, data):
        """Custom validation"""
        start_date = data.get('start_date')
        end_date = data.get('end_date')
        
        if end_date and start_date and end_date <= start_date:
            raise serializers.ValidationError({
                'end_date': 'End date must be after start date.'
            })
        
        return data


class ContractListSerializer(serializers.ModelSerializer):
    """Simplified serializer for contract list view"""
    
    employee_name = serializers.CharField(source='employee.full_name', read_only=True)
    employee_email = serializers.CharField(source='employee.work_mail', read_only=True)
    is_active = serializers.BooleanField(read_only=True)
    
    class Meta:
        model = Contract
        fields = [
            'id',
            'contract_number',
            'employee_name',
            'employee_email',
            'contract_type',
            'position',
            'start_date',
            'end_date',
            'basic_salary',
            'currency',
            'status',
            'is_active',
            'created_at'
        ]


class ContractCreateSerializer(serializers.ModelSerializer):
    """Serializer for creating new contracts"""
    
    class Meta:
        model = Contract
        fields = [
            'employee',
            'contract_type',
            'position',
            'department',
            'start_date',
            'end_date',
            'basic_salary',
            'currency',
            'status',
            'probation_period',
            'working_hours',
            'benefits',
            'notes',
            'approved_by'
        ]
    
    def create(self, validated_data):
        """Create contract with auto-generated contract number"""
        contract = Contract.objects.create(**validated_data)
        return contract


