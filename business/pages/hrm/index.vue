<template>
    <div class="min-h-screen bg-gray-50 p-6">
        <!-- Header -->
        <div class="mb-8">
            <div class="flex items-center justify-between">
                <div>
                    <h1 class="text-3xl font-bold text-gray-900">{{ $t('human_resources') }}</h1>
                    <p class="text-gray-600 mt-2">{{ $t('hr_dashboard_subtitle') }}</p>
                </div>
                <div class="flex space-x-3">
                    <el-button type="primary" @click="refreshDashboard">
                        <IconRefresh class="h-4 w-4 mr-2" />
                        {{ $t('refresh') }}
                    </el-button>
                    <el-button @click="navigateToEmployees">
                        <IconUsers class="h-4 w-4 mr-2" />
                        {{ $t('manage_employees') }}
                    </el-button>
                </div>
            </div>
        </div>

        <!-- Statistics Cards -->
        <div class="mb-8">
            <HRStatsCards :refresh-trigger="refreshTrigger" />
        </div>

        <!-- Charts Grid -->
        <div class="grid grid-cols-1 lg:grid-cols-2 xl:grid-cols-2 gap-6 mb-8">
            <!-- Employee Status Chart -->
            <div class="lg:col-span-1">
                <EmployeeStatusChart :refresh-trigger="refreshTrigger" />
            </div>

            <!-- Employee Growth Chart -->
            <div class="lg:col-span-1">
                <EmployeeGrowthChart :refresh-trigger="refreshTrigger" />
            </div>
        </div>

        <!-- Quick Actions -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
            <el-card class="cursor-pointer hover:shadow-lg transition-shadow" @click="navigateToEmployees">
                <div class="flex items-center space-x-3">
                    <div class="p-3 bg-blue-100 rounded-full">
                        <IconUsers class="h-6 w-6 text-blue-600" />
                    </div>
                    <div>
                        <h3 class="font-semibold text-gray-800">{{ $t('employees') }}</h3>
                        <p class="text-sm text-gray-600">{{ $t('manage_employee_records') }}</p>
                    </div>
                </div>
            </el-card>

            <el-card class="cursor-pointer hover:shadow-lg transition-shadow" @click="navigateToRoles">
                <div class="flex items-center space-x-3">
                    <div class="p-3 bg-green-100 rounded-full">
                        <IconShield class="h-6 w-6 text-green-600" />
                    </div>
                    <div>
                        <h3 class="font-semibold text-gray-800">{{ $t('roles') }}</h3>
                        <p class="text-sm text-gray-600">{{ $t('manage_roles_permissions') }}</p>
                    </div>
                </div>
            </el-card>

            <el-card class="cursor-pointer hover:shadow-lg transition-shadow" @click="navigateToReports">
                <div class="flex items-center space-x-3">
                    <div class="p-3 bg-purple-100 rounded-full">
                        <IconChart class="h-6 w-6 text-purple-600" />
                    </div>
                    <div>
                        <h3 class="font-semibold text-gray-800">{{ $t('reports') }}</h3>
                        <p class="text-sm text-gray-600">{{ $t('generate_hr_reports') }}</p>
                    </div>
                </div>
            </el-card>
        </div>
    </div>
</template>

<script setup lang="ts">
// Icons
import IconRefresh from '~/assets/icons/refresh.svg'
import IconUsers from '~/assets/icons/users.svg'
import IconShield from '~/assets/icons/shield.svg'
import IconChart from '~/assets/icons/chart.svg'

// Components
import HRStatsCards from '~/components/hrm/HRStatsCards.vue'
import EmployeeStatusChart from '~/components/hrm/EmployeeStatusChart.vue'
import EmployeeGrowthChart from '~/components/hrm/EmployeeGrowthChart.vue'

definePageMeta({
    layout: 'hrm'
})

// Use OAuth store for authentication
import { useOauthStore } from '@/stores/oauth'
const oauthStore = useOauthStore()

// Reactive data
const refreshTrigger = ref(0)

// Methods
const refreshDashboard = () => {
    refreshTrigger.value++
    ElMessage.success('Dashboard refreshed')
}

const navigateToEmployees = () => {
    navigateTo('/hrm/employees')
}

const navigateToRoles = () => {
    navigateTo('/hrm/roles')
}

const navigateToReports = () => {
    navigateTo('/hrm/reports')
}

// SEO
useHead({
    title: 'HR Dashboard',
    meta: [
        { name: 'description', content: 'Human Resources management dashboard with statistics and quick actions' }
    ]
})
</script>
