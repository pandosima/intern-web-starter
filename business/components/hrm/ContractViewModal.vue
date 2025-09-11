<template>
  <div v-if="show" class="fixed inset-0 z-50 overflow-y-auto">
    <div class="flex items-end justify-center min-h-screen pt-4 px-4 pb-20 text-center sm:block sm:p-0">
      <!-- Background overlay -->
      <div class="fixed inset-0 bg-gray-500 bg-opacity-75 transition-opacity" @click="close"></div>

      <!-- Modal panel -->
      <div class="inline-block align-bottom bg-white rounded-lg text-left overflow-hidden shadow-xl transform transition-all sm:my-8 sm:align-middle sm:max-w-4xl sm:w-full">
        <div class="bg-white px-4 pt-5 pb-4 sm:p-6 sm:pb-4">
          <div class="sm:flex sm:items-start">
            <div class="w-full">
              <div class="flex items-center justify-between mb-6">
                <h3 class="text-2xl leading-6 font-bold text-gray-900">
                  Contract Details
                </h3>
                <button
                  type="button"
                  @click="close"
                  class="text-gray-400 hover:text-gray-600"
                >
                  <XMarkIcon class="h-6 w-6" />
                </button>
              </div>

              <div v-if="contract" class="space-y-6">
                <!-- Contract Header -->
                <div class="bg-gray-50 rounded-lg p-4">
                  <div class="flex items-center justify-between">
                    <div>
                      <h4 class="text-lg font-semibold text-gray-900">{{ contract.contract_number }}</h4>
                      <p class="text-sm text-gray-600">{{ contract.position }}</p>
                    </div>
                    <span :class="getStatusClass(contract.status)" class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium">
                      {{ formatStatus(contract.status) }}
                    </span>
                  </div>
                </div>

                <!-- Employee Information -->
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                  <div>
                    <h5 class="text-lg font-medium text-gray-900 mb-4">Employee Information</h5>
                    <div class="space-y-3">
                      <div class="flex items-center">
                        <div class="flex-shrink-0 h-12 w-12">
                          <div class="h-12 w-12 rounded-full bg-gray-300 flex items-center justify-center">
                            <span class="text-lg font-medium text-gray-700">
                              {{ getInitials(contract.employee_name) }}
                            </span>
                          </div>
                        </div>
                        <div class="ml-4">
                          <div class="text-sm font-medium text-gray-900">{{ contract.employee_name }}</div>
                          <div class="text-sm text-gray-500">{{ contract.employee_email }}</div>
                        </div>
                      </div>
                    </div>
                  </div>

                  <div>
                    <h5 class="text-lg font-medium text-gray-900 mb-4">Contract Information</h5>
                    <div class="space-y-2">
                      <div class="flex justify-between">
                        <span class="text-sm text-gray-500">Type:</span>
                        <span class="text-sm font-medium text-gray-900">{{ formatContractType(contract.contract_type) }}</span>
                      </div>
                      <div class="flex justify-between">
                        <span class="text-sm text-gray-500">Department:</span>
                        <span class="text-sm font-medium text-gray-900">{{ contract.department || 'N/A' }}</span>
                      </div>
                      <div class="flex justify-between">
                        <span class="text-sm text-gray-500">Working Hours:</span>
                        <span class="text-sm font-medium text-gray-900">{{ contract.working_hours }} hours/week</span>
                      </div>
                    </div>
                  </div>
                </div>

                <!-- Contract Dates -->
                <div>
                  <h5 class="text-lg font-medium text-gray-900 mb-4">Contract Period</h5>
                  <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                    <div class="bg-blue-50 rounded-lg p-4">
                      <div class="text-sm font-medium text-blue-600">Start Date</div>
                      <div class="text-lg font-semibold text-blue-900">{{ formatDate(contract.start_date) }}</div>
                    </div>
                    <div class="bg-green-50 rounded-lg p-4">
                      <div class="text-sm font-medium text-green-600">End Date</div>
                      <div class="text-lg font-semibold text-green-900">
                        {{ contract.end_date ? formatDate(contract.end_date) : 'Indefinite' }}
                      </div>
                    </div>
                    <div class="bg-purple-50 rounded-lg p-4">
                      <div class="text-sm font-medium text-purple-600">Duration</div>
                      <div class="text-lg font-semibold text-purple-900">
                        {{ contract.duration_days ? `${contract.duration_days} days` : 'N/A' }}
                      </div>
                    </div>
                  </div>
                </div>

                <!-- Financial Information -->
                <div>
                  <h5 class="text-lg font-medium text-gray-900 mb-4">Financial Information</h5>
                  <div class="bg-gray-50 rounded-lg p-4">
                    <div class="flex items-center justify-between">
                      <div>
                        <div class="text-sm text-gray-500">Basic Salary</div>
                        <div class="text-2xl font-bold text-gray-900">
                          {{ formatCurrency(contract.basic_salary) }} {{ contract.currency }}
                        </div>
                      </div>
                      <div v-if="contract.probation_period > 0" class="text-right">
                        <div class="text-sm text-gray-500">Probation Period</div>
                        <div class="text-lg font-semibold text-gray-900">{{ contract.probation_period }} days</div>
                      </div>
                    </div>
                  </div>
                </div>

                <!-- Benefits -->
                <div v-if="contract.benefits">
                  <h5 class="text-lg font-medium text-gray-900 mb-4">Benefits</h5>
                  <div class="bg-gray-50 rounded-lg p-4">
                    <p class="text-sm text-gray-700 whitespace-pre-line">{{ contract.benefits }}</p>
                  </div>
                </div>

                <!-- Notes -->
                <div v-if="contract.notes">
                  <h5 class="text-lg font-medium text-gray-900 mb-4">Notes</h5>
                  <div class="bg-gray-50 rounded-lg p-4">
                    <p class="text-sm text-gray-700 whitespace-pre-line">{{ contract.notes }}</p>
                  </div>
                </div>

                <!-- Approval Information -->
                <div v-if="contract.approved_by_name">
                  <h5 class="text-lg font-medium text-gray-900 mb-4">Approval Information</h5>
                  <div class="bg-green-50 rounded-lg p-4">
                    <div class="flex items-center justify-between">
                      <div>
                        <div class="text-sm text-green-600">Approved by</div>
                        <div class="text-lg font-semibold text-green-900">{{ contract.approved_by_name }}</div>
                      </div>
                      <div class="text-right">
                        <div class="text-sm text-green-600">Approved at</div>
                        <div class="text-lg font-semibold text-green-900">{{ formatDateTime(contract.approved_at) }}</div>
                      </div>
                    </div>
                  </div>
                </div>

                <!-- Contract Status -->
                <div>
                  <h5 class="text-lg font-medium text-gray-900 mb-4">Contract Status</h5>
                  <div class="flex items-center space-x-4">
                    <div class="flex items-center">
                      <div :class="contract.is_active ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'" class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium">
                        {{ contract.is_active ? 'Active' : 'Inactive' }}
                      </div>
                    </div>
                    <div class="text-sm text-gray-500">
                      Created: {{ formatDateTime(contract.created_at) }}
                    </div>
                    <div v-if="contract.updated_at !== contract.created_at" class="text-sm text-gray-500">
                      Updated: {{ formatDateTime(contract.updated_at) }}
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Footer -->
        <div class="bg-gray-50 px-4 py-3 sm:px-6 sm:flex sm:flex-row-reverse">
          <div class="flex space-x-3">
            <button
              v-if="contract && ['active', 'pending'].includes(contract.status)"
              @click="handleTerminate"
              class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-red-600 hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-red-500"
            >
              <ExclamationTriangleIcon class="h-4 w-4 mr-2" />
              Terminate
            </button>
            <button
              v-if="contract && contract.status === 'pending'"
              @click="handleApprove"
              class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-green-600 hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500"
            >
              <CheckCircleIcon class="h-4 w-4 mr-2" />
              Approve
            </button>
            <button
              @click="handleEdit"
              class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              <PencilIcon class="h-4 w-4 mr-2" />
              Edit
            </button>
          </div>
          <button
            type="button"
            @click="close"
            class="mt-3 w-full inline-flex justify-center rounded-md border border-gray-300 shadow-sm px-4 py-2 bg-white text-base font-medium text-gray-700 hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500 sm:mt-0 sm:ml-3 sm:w-auto sm:text-sm"
          >
            Close
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { XMarkIcon, ExclamationTriangleIcon, CheckCircleIcon, PencilIcon } from '@heroicons/vue/24/outline'

const props = defineProps({
  show: {
    type: Boolean,
    default: false
  },
  contract: {
    type: Object,
    default: null
  }
})

const emit = defineEmits(['close', 'edit', 'approve', 'terminate'])

// Methods
const close = () => {
  emit('close')
}

const handleEdit = () => {
  emit('edit', props.contract)
  close()
}

const handleApprove = () => {
  emit('approve', props.contract)
}

const handleTerminate = () => {
  emit('terminate', props.contract)
}

// Utility functions
const formatDate = (date: any) => {
  if (!date) return 'N/A'
  return new Date(date).toLocaleDateString('en-US', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const formatDateTime = (date: any) => {
  if (!date) return 'N/A'
  return new Date(date).toLocaleString('en-US', {
    year: 'numeric',
    month: 'short',
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}

const formatCurrency = (amount: any) => {
  return new Intl.NumberFormat('vi-VN').format(amount)
}

const formatStatus = (status: any) => {
  const statusMap: Record<string, string> = {
    draft: 'Draft',
    pending: 'Pending',
    active: 'Active',
    expired: 'Expired',
    terminated: 'Terminated',
    cancelled: 'Cancelled'
  }
  return statusMap[status] || status
}

const formatContractType = (type: any) => {
  const typeMap: Record<string, string> = {
    full_time: 'Full Time',
    part_time: 'Part Time',
    contractor: 'Contractor',
    intern: 'Intern',
    temporary: 'Temporary',
    freelance: 'Freelance'
  }
  return typeMap[type] || type
}

const getStatusClass = (status: any) => {
  const classes: Record<string, string> = {
    draft: 'bg-gray-100 text-gray-800',
    pending: 'bg-yellow-100 text-yellow-800',
    active: 'bg-green-100 text-green-800',
    expired: 'bg-red-100 text-red-800',
    terminated: 'bg-red-100 text-red-800',
    cancelled: 'bg-gray-100 text-gray-800'
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}

const getInitials = (name: any) => {
  if (!name) return '??'
  return name.split(' ').map((n: any) => n[0]).join('').toUpperCase().slice(0, 2)
}
</script>
