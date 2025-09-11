from django.core.management.base import BaseCommand
from health_check.services import HealthCheckManager


class Command(BaseCommand):
    help = 'Initialize default health check services'

    def handle(self, *args, **options):
        self.stdout.write('Initializing default health check services...')
        
        try:
            HealthCheckManager.initialize_default_services()
            self.stdout.write(
                self.style.SUCCESS('Successfully initialized default health check services')
            )
        except Exception as e:
            self.stdout.write(
                self.style.ERROR(f'Error initializing services: {str(e)}')
            )
