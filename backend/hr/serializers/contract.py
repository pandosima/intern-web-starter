from rest_framework import serializers
from hr.models.contract import Contract
from businesses.serializers.employee import EmployeeShortSerializer
from hr.serializers.unit import UnitShortSerializer
from hr.models.unit import Unit

class ContractSerializer(serializers.ModelSerializer):
    # Read-only
    employee = EmployeeShortSerializer(read_only=True)
    unit = UnitShortSerializer(read_only=True)

    # Write-only for POST/PUT
    unit_id = serializers.PrimaryKeyRelatedField(
        source="unit",
        queryset=Unit.objects.all(),
        write_only=True,
        required=False,
        allow_null=True
    )

    class Meta:
        model = Contract
        fields = [
            "id",
            "employee",  # read-only
            "unit", "unit_id",
            "contract_type",
            "start_date",
            "end_date",
        ]
