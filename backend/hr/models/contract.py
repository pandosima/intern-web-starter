from django.db import models
from django.utils import timezone
from base.models import TimeStampedModel
from businesses.models.employee import Employee
from hr.models.unit import Unit  # nếu có model Unit

class ContractType(models.TextChoices):
    FULL_TIME = "FULL_TIME", "Full-time"
    PART_TIME = "PART_TIME", "Part-time"
    INTERNSHIP = "INTERNSHIP", "Internship"

class Contract(TimeStampedModel):
    employee = models.ForeignKey(Employee, on_delete=models.CASCADE, related_name="contracts")
    unit = models.ForeignKey(Unit, on_delete=models.SET_NULL, null=True, blank=True, related_name="contracts")
    contract_type = models.CharField(max_length=30, choices=ContractType.choices, default=ContractType.FULL_TIME)
    start_date = models.DateField(default=timezone.now)
    end_date = models.DateField(null=True, blank=True)

    class Meta:
        db_table = "contracts"

    def __str__(self):
        return f"{self.employee.first_name} {self.employee.last_name} - {self.contract_type}"
