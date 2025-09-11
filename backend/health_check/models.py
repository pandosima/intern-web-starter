from django.db import models
from django.utils import timezone


class ServiceStatus(models.Model):
    """
    Model để track trạng thái của các services
    """
    STATUS_CHOICES = [
        ('healthy', 'Healthy'),
        ('unhealthy', 'Unhealthy'),
        ('degraded', 'Degraded'),
        ('unknown', 'Unknown'),
    ]
    
    SERVICE_TYPES = [
        ('database', 'Database'),
        ('redis', 'Redis'),
        ('elasticsearch', 'Elasticsearch'),
        ('external_api', 'External API'),
        ('storage', 'Storage'),
        ('queue', 'Queue'),
        ('cache', 'Cache'),
        ('custom', 'Custom Service'),
    ]
    
    name = models.CharField(max_length=100, unique=True, verbose_name="Service Name")
    service_type = models.CharField(
        max_length=20, 
        choices=SERVICE_TYPES, 
        default='custom',
        verbose_name="Service Type"
    )
    status = models.CharField(
        max_length=20, 
        choices=STATUS_CHOICES, 
        default='unknown',
        verbose_name="Status"
    )
    last_check = models.DateTimeField(auto_now=True, verbose_name="Last Check")
    response_time = models.FloatField(null=True, blank=True, verbose_name="Response Time (ms)")
    error_message = models.TextField(blank=True, null=True, verbose_name="Error Message")
    endpoint = models.URLField(blank=True, null=True, verbose_name="Health Check Endpoint")
    is_active = models.BooleanField(default=True, verbose_name="Is Active")
    created_at = models.DateTimeField(auto_now_add=True, verbose_name="Created At")
    updated_at = models.DateTimeField(auto_now=True, verbose_name="Updated At")
    
    class Meta:
        db_table = "health_check_services"
        ordering = ['name']
        verbose_name = "Service Status"
        verbose_name_plural = "Service Statuses"
    
    def __str__(self):
        return f"{self.name} ({self.get_status_display()})"
    
    @property
    def is_healthy(self):
        return self.status == 'healthy'
    
    @property
    def status_color(self):
        colors = {
            'healthy': 'green',
            'unhealthy': 'red',
            'degraded': 'yellow',
            'unknown': 'gray'
        }
        return colors.get(self.status, 'gray')


class HealthCheckLog(models.Model):
    """
    Model để log lịch sử health check
    """
    service = models.ForeignKey(
        ServiceStatus, 
        on_delete=models.CASCADE, 
        related_name='logs',
        verbose_name="Service"
    )
    status = models.CharField(
        max_length=20, 
        choices=ServiceStatus.STATUS_CHOICES,
        verbose_name="Status"
    )
    response_time = models.FloatField(null=True, blank=True, verbose_name="Response Time (ms)")
    error_message = models.TextField(blank=True, null=True, verbose_name="Error Message")
    checked_at = models.DateTimeField(auto_now_add=True, verbose_name="Checked At")
    
    class Meta:
        db_table = "health_check_logs"
        ordering = ['-checked_at']
        verbose_name = "Health Check Log"
        verbose_name_plural = "Health Check Logs"
    
    def __str__(self):
        return f"{self.service.name} - {self.get_status_display()} at {self.checked_at}"
