from django.urls import path, include
from rest_framework_nested import routers
from .views import (EmployeeViewSet, 
                    EmployeeCustomFieldViewSet, 
                    EmployeeAdditionalInformationViewSet)
from hr.views import ContractViewSet

router = routers.SimpleRouter(trailing_slash=False)
router.register(r'employee-custom-fields', EmployeeCustomFieldViewSet, basename="employee-custom-fields")
router.register(r'employees', EmployeeViewSet, basename="employees")

employee_router = routers.NestedSimpleRouter(router, r'employees', lookup='employee')
employee_router.register(r'additional-information', EmployeeAdditionalInformationViewSet, basename="additional-information")
employee_router.register(r'contracts', ContractViewSet, basename="employee-contracts")

urlpatterns = [
    path('api/v1/', include(router.urls)),
    path('api/v1/', include(employee_router.urls)),
]
