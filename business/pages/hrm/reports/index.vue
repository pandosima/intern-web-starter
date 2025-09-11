<template>
    <div class="min-h-screen bg-gray-50 p-6">
        <!-- Header -->
        <div class="mb-8">
            <div class="flex items-center justify-between">
                <div>
                    <h1 class="text-3xl font-bold text-gray-900">{{ $t('reports') }}</h1>
                    <p class="text-gray-600 mt-2">Generate and view HR reports and analytics</p>
                </div>
                <div class="flex space-x-3">
                    <el-button type="primary" @click="refreshReports">
                        <IconRefresh class="h-4 w-4 mr-2" />
                        {{ $t('refresh') }}
                    </el-button>
                    <el-button @click="generateReport">
                        <IconChart class="h-4 w-4 mr-2" />
                        Generate Report
                    </el-button>
                </div>
            </div>
        </div>

        <!-- Report Categories -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 mb-8">
            <!-- Employee Reports -->
            <el-card class="cursor-pointer hover:shadow-lg transition-shadow" @click="viewEmployeeReports">
                <div class="flex items-center space-x-4">
                    <div class="p-3 bg-blue-100 rounded-full">
                        <IconUsers class="h-8 w-8 text-blue-600" />
                    </div>
                    <div>
                        <h3 class="text-lg font-semibold text-gray-800">Employee Reports</h3>
                        <p class="text-sm text-gray-600">Detailed employee statistics and analytics</p>
                    </div>
                </div>
            </el-card>

            <!-- Attendance Reports -->
            <el-card class="cursor-pointer hover:shadow-lg transition-shadow" @click="viewAttendanceReports">
                <div class="flex items-center space-x-4">
                    <div class="p-3 bg-green-100 rounded-full">
                        <IconCalendar class="h-8 w-8 text-green-600" />
                    </div>
                    <div>
                        <h3 class="text-lg font-semibold text-gray-800">Attendance Reports</h3>
                        <p class="text-sm text-gray-600">Track employee attendance and working hours</p>
                    </div>
                </div>
            </el-card>

            <!-- Performance Reports -->
            <el-card class="cursor-pointer hover:shadow-lg transition-shadow" @click="viewPerformanceReports">
                <div class="flex items-center space-x-4">
                    <div class="p-3 bg-purple-100 rounded-full">
                        <IconChart class="h-8 w-8 text-purple-600" />
                    </div>
                    <div>
                        <h3 class="text-lg font-semibold text-gray-800">Performance Reports</h3>
                        <p class="text-sm text-gray-600">Employee performance and evaluation reports</p>
                    </div>
                </div>
            </el-card>
        </div>

        <!-- Quick Reports -->
        <div class="bg-white rounded-lg shadow-lg p-6">
            <h3 class="text-lg font-semibold text-gray-800 mb-4">Quick Reports</h3>
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
                <el-button @click="generateQuickReport('monthly')" class="h-20 flex flex-col items-center justify-center">
                    <span class="text-sm font-medium">Monthly Summary</span>
                    <span class="text-xs text-gray-500">Current month overview</span>
                </el-button>
                
                <el-button @click="generateQuickReport('quarterly')" class="h-20 flex flex-col items-center justify-center">
                    <span class="text-sm font-medium">Quarterly Report</span>
                    <span class="text-xs text-gray-500">Last 3 months data</span>
                </el-button>
                
                <el-button @click="generateQuickReport('annual')" class="h-20 flex flex-col items-center justify-center">
                    <span class="text-sm font-medium">Annual Report</span>
                    <span class="text-xs text-gray-500">Full year analysis</span>
                </el-button>
                
                <el-button @click="generateQuickReport('custom')" class="h-20 flex flex-col items-center justify-center">
                    <span class="text-sm font-medium">Custom Report</span>
                    <span class="text-xs text-gray-500">Choose date range</span>
                </el-button>
            </div>
        </div>

        <!-- Recent Reports -->
        <div class="mt-8 bg-white rounded-lg shadow-lg p-6">
            <h3 class="text-lg font-semibold text-gray-800 mb-4">Recent Reports</h3>
            <div class="space-y-4">
                <div v-for="report in recentReports" :key="report.id" 
                     class="flex items-center justify-between p-4 border border-gray-200 rounded-lg hover:bg-gray-50">
                    <div class="flex items-center space-x-4">
                        <div class="p-2 bg-gray-100 rounded">
                            <IconChart class="h-5 w-5 text-gray-600" />
                        </div>
                        <div>
                            <h4 class="font-medium text-gray-900">{{ report.name }}</h4>
                            <p class="text-sm text-gray-500">Generated on {{ report.date }}</p>
                        </div>
                    </div>
                    <div class="flex space-x-2">
                        <el-button size="small" @click="viewReport(report)">View</el-button>
                        <el-button size="small" @click="downloadReport(report)">Download</el-button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script setup lang="ts">
import IconRefresh from '~/assets/icons/refresh.svg'
import IconChart from '~/assets/icons/chart.svg'
import IconUsers from '~/assets/icons/users.svg'
import IconCalendar from '~/assets/icons/calendar.svg'

definePageMeta({
    layout: 'hrm'
})

// Sample data for recent reports
const recentReports = ref([
    { id: 1, name: 'Monthly Employee Report - September 2025', date: '2025-09-10' },
    { id: 2, name: 'Quarterly Performance Summary', date: '2025-09-08' },
    { id: 3, name: 'Annual Leave Statistics', date: '2025-09-05' }
])

// Methods
const refreshReports = () => {
    ElMessage.success('Reports refreshed')
}

const generateReport = () => {
    ElMessage.info('Report generation feature coming soon')
}

const viewEmployeeReports = () => {
    ElMessage.info('Employee reports feature coming soon')
}

const viewAttendanceReports = () => {
    ElMessage.info('Attendance reports feature coming soon')
}

const viewPerformanceReports = () => {
    ElMessage.info('Performance reports feature coming soon')
}

const generateQuickReport = (type: string) => {
    ElMessage.info(`${type} report generation coming soon`)
}

const viewReport = (report: any) => {
    ElMessage.info(`Viewing ${report.name}`)
}

const downloadReport = (report: any) => {
    ElMessage.info(`Downloading ${report.name}`)
}

// SEO
useHead({
    title: 'HR Reports',
    meta: [
        { name: 'description', content: 'Generate and view HR reports and analytics' }
    ]
})
</script>
