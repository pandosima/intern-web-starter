<template>
    <div class="flex flex-col justify-center pt-20 px-5 gap-2">
        <!-- Statistics Cards -->
        <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
            <div class="bg-white p-4 rounded-lg shadow">
                <h3 class="text-lg font-semibold text-gray-700">Total Employees</h3>
                <p class="text-2xl font-bold text-blue-600">{{ employees.length }}</p>
            </div>
            <div class="bg-white p-4 rounded-lg shadow">
                <h3 class="text-lg font-semibold text-gray-700">Active</h3>
                <p class="text-2xl font-bold text-green-600">{{ activeEmployees }}</p>
            </div>
            <div class="bg-white p-4 rounded-lg shadow">
                <h3 class="text-lg font-semibold text-gray-700">On Leave</h3>
                <p class="text-2xl font-bold text-yellow-600">{{ onLeaveEmployees }}</p>
            </div>
            <div class="bg-white p-4 rounded-lg shadow">
                <h3 class="text-lg font-semibold text-gray-700">Departments</h3>
                <p class="text-2xl font-bold text-purple-600">{{ departments.length }}</p>
            </div>
        </div>

        <!-- Employee Table -->
        <div class="bg-white rounded-lg shadow overflow-hidden">
            <div class="px-6 py-4 border-b border-gray-200">
                <h3 class="text-lg font-medium text-gray-900">Employees</h3>
            </div>
            <div class="overflow-x-auto">
                <table class="min-w-full divide-y divide-gray-200">
                    <thead class="bg-gray-50">
                        <tr>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Employee ID</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Full Name</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Email</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Position</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Department</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Hire Date</th>
                        </tr>
                    </thead>
                    <tbody class="bg-white divide-y divide-gray-200">
                        <tr v-for="employee in employees" :key="employee.id" class="hover:bg-gray-50">
                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">{{ employee.employee_id }}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ employee.full_name }}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ employee.email }}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ employee.position }}</td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ employee.department }}</td>
                            <td class="px-6 py-4 whitespace-nowrap">
                                <span 
                                    :class="getStatusClass(employee.status)"
                                    class="inline-flex px-2 py-1 text-xs font-semibold rounded-full"
                                >
                                    {{ formatStatus(employee.status) }}
                                </span>
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ formatDate(employee.hire_date) }}</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</template>

<script setup lang="ts">
definePageMeta({
  layout: 'hrm'
})

// Fake data tương tự như trong database
const employees = ref([
    {
        id: 1,
        employee_id: 'EMP001',
        full_name: 'Employee1 Lastname',
        email: 'employee01@company.com',
        position: 'Developer',
        department: 'Engineering',
        status: 'active',
        hire_date: '2024-01-15'
    },
    {
        id: 2,
        employee_id: 'EMP002',
        full_name: 'Employee2 Lastname',
        email: 'employee02@company.com',
        position: 'Manager',
        department: 'HR',
        status: 'active',
        hire_date: '2023-11-20'
    },
    {
        id: 3,
        employee_id: 'EMP003',
        full_name: 'Employee3 Lastname',
        email: 'employee03@company.com',
        position: 'Analyst',
        department: 'Finance',
        status: 'active',
        hire_date: '2024-03-10'
    },
    {
        id: 4,
        employee_id: 'EMP004',
        full_name: 'Employee4 Lastname',
        email: 'employee04@company.com',
        position: 'Specialist',
        department: 'Sales',
        status: 'on_leave',
        hire_date: '2023-08-05'
    },
    {
        id: 5,
        employee_id: 'EMP005',
        full_name: 'Employee5 Lastname',
        email: 'employee05@company.com',
        position: 'Officer',
        department: 'IT',
        status: 'active',
        hire_date: '2024-02-28'
    },
    {
        id: 6,
        employee_id: 'EMP006',
        full_name: 'Employee6 Lastname',
        email: 'employee06@company.com',
        position: 'Senior Developer',
        department: 'Engineering',
        status: 'active',
        hire_date: '2023-06-12'
    },
    {
        id: 7,
        employee_id: 'EMP007',
        full_name: 'Employee7 Lastname',
        email: 'employee07@company.com',
        position: 'HR Manager',
        department: 'HR',
        status: 'active',
        hire_date: '2023-04-18'
    },
    {
        id: 8,
        employee_id: 'EMP008',
        full_name: 'Employee8 Lastname',
        email: 'employee08@company.com',
        position: 'Financial Analyst',
        department: 'Finance',
        status: 'active',
        hire_date: '2024-01-02'
    },
    {
        id: 9,
        employee_id: 'EMP009',
        full_name: 'Employee9 Lastname',
        email: 'employee09@company.com',
        position: 'Sales Representative',
        department: 'Sales',
        status: 'active',
        hire_date: '2023-12-14'
    },
    {
        id: 10,
        employee_id: 'EMP010',
        full_name: 'Employee10 Lastname',
        email: 'employee10@company.com',
        position: 'IT Support',
        department: 'IT',
        status: 'active',
        hire_date: '2024-04-07'
    }
]);

// Computed properties
const activeEmployees = computed(() => 
    employees.value.filter(emp => emp.status === 'active').length
);

const onLeaveEmployees = computed(() => 
    employees.value.filter(emp => emp.status === 'on_leave').length
);

const departments = computed(() => 
    [...new Set(employees.value.map(emp => emp.department))]
);

// Helper functions
const getStatusClass = (status: string) => {
    switch (status) {
        case 'active': return 'bg-green-100 text-green-800';
        case 'inactive': return 'bg-red-100 text-red-800';
        case 'on_leave': return 'bg-yellow-100 text-yellow-800';
        case 'terminated': return 'bg-gray-100 text-gray-800';
        default: return 'bg-gray-100 text-gray-800';
    }
};

const formatStatus = (status: string) => {
    return status.replace('_', ' ').toUpperCase();
};

const formatDate = (dateString: string) => {
    return new Date(dateString).toLocaleDateString('en-US', {
        year: 'numeric',
        month: 'short',
        day: 'numeric'
    });
};
</script>
