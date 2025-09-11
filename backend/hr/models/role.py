from django.db import models
from base.models import TimeStampedModel


class Role(TimeStampedModel):
    ROLE_TYPES = [
        ('admin', 'Administrator'),
        ('manager', 'Manager'),
        ('employee', 'Employee'),
        ('hr', 'HR Staff'),
        ('finance', 'Finance Staff'),
        ('it', 'IT Staff'),
        ('sales', 'Sales Staff'),
        ('marketing', 'Marketing Staff'),
    ]
    
    name = models.CharField(max_length=100, unique=True)
    description = models.TextField(blank=True)
    role_type = models.CharField(max_length=20, choices=ROLE_TYPES)
    permissions = models.JSONField(default=list, blank=True)
    is_active = models.BooleanField(default=True)
    
    class Meta:
        db_table = 'hr_role'
        verbose_name = 'Role'
        verbose_name_plural = 'Roles'
        ordering = ['name']
    
    def __str__(self):
        return self.name


class EmployeeRole(TimeStampedModel):
    employee = models.ForeignKey('Employee', on_delete=models.CASCADE, related_name='roles')
    role = models.ForeignKey(Role, on_delete=models.CASCADE, related_name='employees')
    assigned_date = models.DateField(auto_now_add=True)
    is_primary = models.BooleanField(default=False)
    
    class Meta:
        db_table = 'hr_employee_role'
        unique_together = ['employee', 'role']
        verbose_name = 'Employee Role'
        verbose_name_plural = 'Employee Roles'
    
    def __str__(self):
        return f"{self.employee} - {self.role}"
