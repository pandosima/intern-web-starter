from django.db import models
from base.models import TimeStampedModel
from businesses.models import Employee
from common.constants import ContractStatus, ContractType


class Contract(TimeStampedModel):
    """Model for managing employee contracts"""
    
    # Basic Information
    contract_number = models.CharField(max_length=50, unique=True, help_text="Unique contract number")
    employee = models.ForeignKey(Employee, on_delete=models.CASCADE, related_name="contracts")
    
    # Contract Details
    contract_type = models.CharField(
        max_length=20, 
        choices=ContractType.choices(), 
        default=ContractType.FULL_TIME.value,
        help_text="Type of contract"
    )
    position = models.CharField(max_length=100, help_text="Position/Job title")
    department = models.CharField(max_length=100, blank=True, null=True)
    
    # Dates
    start_date = models.DateField(help_text="Contract start date")
    end_date = models.DateField(blank=True, null=True, help_text="Contract end date (null for indefinite)")
    
    # Financial Information
    basic_salary = models.DecimalField(
        max_digits=12, 
        decimal_places=2, 
        help_text="Basic salary amount"
    )
    currency = models.CharField(max_length=3, default="VND", help_text="Currency code")
    
    # Contract Status
    status = models.CharField(
        max_length=20, 
        choices=ContractStatus.choices(), 
        default=ContractStatus.ACTIVE.value,
        help_text="Current contract status"
    )
    
    # Additional Information
    probation_period = models.IntegerField(
        default=0, 
        help_text="Probation period in days"
    )
    working_hours = models.IntegerField(
        default=40, 
        help_text="Working hours per week"
    )
    benefits = models.TextField(blank=True, null=True, help_text="Additional benefits")
    notes = models.TextField(blank=True, null=True, help_text="Additional notes")
    
    # Approval Information
    approved_by = models.ForeignKey(
        Employee, 
        on_delete=models.SET_NULL, 
        null=True, 
        blank=True, 
        related_name="approved_contracts",
        help_text="Employee who approved this contract"
    )
    approved_at = models.DateTimeField(blank=True, null=True)
    
    class Meta:
        db_table = "hr_contracts"
        ordering = ["-created_at"]
        verbose_name = "Contract"
        verbose_name_plural = "Contracts"
    
    def __str__(self):
        return f"{self.contract_number} - {self.employee.full_name}"
    
    @property
    def is_active(self):
        """Check if contract is currently active"""
        from django.utils import timezone
        today = timezone.now().date()
        return (
            self.status == ContractStatus.ACTIVE.value and
            self.start_date <= today and
            (self.end_date is None or self.end_date >= today)
        )
    
    @property
    def duration_days(self):
        """Calculate contract duration in days"""
        if self.end_date and self.start_date:
            return (self.end_date - self.start_date).days
        return None
    
    def save(self, *args, **kwargs):
        # Auto-generate contract number if not provided
        if not self.contract_number:
            from django.utils import timezone
            year = timezone.now().year
            last_contract = Contract.objects.filter(
                contract_number__startswith=f"CT{year}"
            ).order_by('-contract_number').first()
            
            if last_contract:
                last_number = int(last_contract.contract_number[-4:])
                new_number = last_number + 1
            else:
                new_number = 1
            
            self.contract_number = f"CT{year}{new_number:04d}"
        
        super().save(*args, **kwargs)
