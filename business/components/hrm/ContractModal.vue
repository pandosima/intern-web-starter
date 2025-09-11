<template>
  <div v-if="show" class="fixed inset-0 z-50 overflow-y-auto">
    <div class="flex items-end justify-center min-h-screen pt-4 px-4 pb-20 text-center sm:block sm:p-0">
      <!-- Background overlay -->
      <div class="fixed inset-0 bg-gray-500 bg-opacity-75 transition-opacity" @click="close"></div>

      <!-- Modal panel -->
      <div class="inline-block align-bottom bg-white rounded-lg text-left overflow-hidden shadow-xl transform transition-all sm:my-8 sm:align-middle sm:max-w-4xl sm:w-full">
        <form @submit.prevent="handleSubmit">
          <div class="bg-white px-4 pt-5 pb-4 sm:p-6 sm:pb-4">
            <div class="sm:flex sm:items-start">
              <div class="w-full">
                <div class="flex items-center justify-between mb-4">
                  <h3 class="text-lg leading-6 font-medium text-gray-900">
                    {{ isEdit ? 'Edit Contract' : 'Create New Contract' }}
                  </h3>
                  <button
                    type="button"
                    @click="close"
                    class="text-gray-400 hover:text-gray-600"
                  >
                    <XMarkIcon class="h-6 w-6" />
                  </button>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                  <!-- Employee (read-only) -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Employee *
                    </label>
                    <input
                      :value="employeeDisplay"
                      type="text"
                      disabled
                      class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm bg-gray-100 text-gray-700 sm:text-sm"
                      placeholder="Chưa có nhân viên"
                    />
                    <!-- keep employee id in form (hidden) -->
                    <input type="hidden" v-model="form.employee" />
                    <p v-if="!form.employee" class="mt-1 text-xs text-red-600">Vui lòng gán nhân viên trước khi tạo hợp đồng.</p>
                  </div>

                  <!-- Contract Type -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Contract Type *
                    </label>
                    <select
                      v-model="form.contract_type"
                      required
                      class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                    >
                      <option value="">Select Type</option>
                      <option value="full_time">Full Time</option>
                      <option value="part_time">Part Time</option>
                      <option value="contractor">Contractor</option>
                      <option value="intern">Intern</option>
                      <option value="temporary">Temporary</option>
                      <option value="freelance">Freelance</option>
                    </select>
                  </div>

                  <!-- Position -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Position *
                    </label>
                    <input
                      v-model="form.position"
                      type="text"
                      required
                      class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                      placeholder="Job title/position"
                    />
                  </div>

                  <!-- Department -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Department
                    </label>
                    <input
                      v-model="form.department"
                      type="text"
                      class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                      placeholder="Department name"
                    />
                  </div>

                  <!-- Start Date -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Start Date *
                    </label>
                    <input
                      v-model="form.start_date"
                      type="date"
                      required
                      class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                    />
                  </div>

                  <!-- End Date -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      End Date
                    </label>
                    <input
                      v-model="form.end_date"
                      type="date"
                      class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                    />
                    <p class="mt-1 text-xs text-gray-500">Leave empty for indefinite contract</p>
                  </div>

                  <!-- Basic Salary -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Basic Salary *
                    </label>
                    <div class="flex">
                      <input
                        v-model="form.basic_salary"
                        type="number"
                        step="0.01"
                        required
                        class="block w-full px-3 py-2 border border-gray-300 rounded-l-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                        placeholder="0.00"
                      />
                      <select
                        v-model="form.currency"
                        class="px-3 py-2 border border-l-0 border-gray-300 rounded-r-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                      >
                        <option value="VND">VND</option>
                        <option value="USD">USD</option>
                        <option value="EUR">EUR</option>
                      </select>
                    </div>
                  </div>

                  <!-- Status -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Status *
                    </label>
                    <select
                      v-model="form.status"
                      required
                      class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                    >
                      <option value="draft">Draft</option>
                      <option value="pending">Pending</option>
                      <option value="active">Active</option>
                      <option value="expired">Expired</option>
                      <option value="terminated">Terminated</option>
                      <option value="cancelled">Cancelled</option>
                    </select>
                  </div>

                  <!-- Probation Period -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Probation Period (days)
                    </label>
                    <input
                      v-model="form.probation_period"
                      type="number"
                      min="0"
                      class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                      placeholder="0"
                    />
                  </div>

                  <!-- Working Hours -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Working Hours per Week
                    </label>
                    <input
                      v-model="form.working_hours"
                      type="number"
                      min="1"
                      max="168"
                      class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                      placeholder="40"
                    />
                  </div>
                </div>

                <!-- Benefits -->
                <div class="mt-6">
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Benefits
                  </label>
                  <textarea
                    v-model="form.benefits"
                    rows="3"
                    class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                    placeholder="Additional benefits and perks..."
                  ></textarea>
                </div>

                <!-- Notes -->
                <div class="mt-6">
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Notes
                  </label>
                  <textarea
                    v-model="form.notes"
                    rows="3"
                    class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                    placeholder="Additional notes..."
                  ></textarea>
                </div>
              </div>
            </div>
          </div>

          <!-- Footer -->
          <div class="bg-gray-50 px-4 py-3 sm:px-6 sm:flex sm:flex-row-reverse">
            <p v-if="errorMsg" class="mr-auto text-sm text-red-600">{{ errorMsg }}</p>
            <button
              type="submit"
              :disabled="loading"
              class="w-full inline-flex justify-center rounded-md border border-transparent shadow-sm px-4 py-2 bg-blue-600 text-base font-medium text-white hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 sm:ml-3 sm:w-auto sm:text-sm disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <span v-if="loading" class="animate-spin rounded-full h-4 w-4 border-b-2 border-white mr-2"></span>
              {{ isEdit ? 'Update Contract' : 'Create Contract' }}
            </button>
            <button
              type="button"
              @click="close"
              class="mt-3 w-full inline-flex justify-center rounded-md border border-gray-300 shadow-sm px-4 py-2 bg-white text-base font-medium text-gray-700 hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500 sm:mt-0 sm:ml-3 sm:w-auto sm:text-sm"
            >
              Cancel
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { XMarkIcon } from '@heroicons/vue/24/outline'
import { useContractStore } from '~/stores/hrm/contract'

const props = defineProps({
  show: {
    type: Boolean,
    default: false
  },
  contract: {
    type: Object,
    default: null
  },
  isEdit: {
    type: Boolean,
    default: false
  }
})

const emit = defineEmits(['close', 'saved'])

const contractStore = useContractStore()

// Form data
const form = ref({
  employee: '',
  contract_type: '',
  position: '',
  department: '',
  start_date: '',
  end_date: '',
  basic_salary: '',
  currency: 'VND',
  status: 'draft',
  probation_period: 0,
  working_hours: 40,
  benefits: '',
  notes: ''
})

const employees = ref<any[]>([])
const loading = ref(false)
const errorMsg = ref('')

const employeeDisplay = computed(() => {
  if (!form.value.employee) return ''
  const found = employees.value.find((e:any) => e.id === form.value.employee)
  if (!found) return ''
  return `${found.first_name || ''} ${found.last_name || ''} (${found.work_mail || found.email || ''})`.trim()
})

// Watch for contract changes
watch(() => props.contract, (newContract) => {
  if (newContract && props.isEdit) {
    form.value = {
      employee: newContract.employee?.id || '',
      contract_type: newContract.contract_type || '',
      position: newContract.position || '',
      department: newContract.department || '',
      start_date: newContract.start_date || '',
      end_date: newContract.end_date || '',
      basic_salary: newContract.basic_salary || '',
      currency: newContract.currency || 'VND',
      status: newContract.status || 'draft',
      probation_period: newContract.probation_period || 0,
      working_hours: newContract.working_hours || 40,
      benefits: newContract.benefits || '',
      notes: newContract.notes || ''
    }
  } else if (!props.isEdit) {
    // Reset form for new contract
    form.value = {
      employee: '',
      contract_type: '',
      position: '',
      department: '',
      start_date: '',
      end_date: '',
      basic_salary: '',
      currency: 'VND',
      status: 'draft',
      probation_period: 0,
      working_hours: 40,
      benefits: '',
      notes: ''
    }
  }
}, { immediate: true })

// Methods
const close = () => {
  emit('close')
}

const handleSubmit = async () => {
  try {
    loading.value = true
    errorMsg.value = ''
    
    if (props.isEdit) {
      await contractStore.updateContract(props.contract.id, form.value)
    } else {
      await contractStore.createContract(form.value)
    }
    
    emit('saved')
  } catch (error) {
    console.error('Error saving contract:', error)
    try {
      const err:any = error as any
      if (err?.data) {
        errorMsg.value = typeof err.data === 'string' ? err.data : JSON.stringify(err.data)
      } else if (err?.message) {
        errorMsg.value = err.message
      } else {
        errorMsg.value = 'Không thể lưu hợp đồng. Vui lòng kiểm tra dữ liệu và quyền truy cập.'
      }
    } catch (_) {
      errorMsg.value = 'Không thể lưu hợp đồng. Vui lòng thử lại.'
    }
  } finally {
    loading.value = false
  }
}

const loadEmployees = async () => {
  try {
    const { $api } = useNuxtApp()
    const res:any = await $api('/employees', { params: { page_size: 100 } })
    const list = res.results || res.data || res || []
    employees.value = list.map((e:any) => ({
      id: e.id || e.pk || e.uuid || e._id || e?.id,
      first_name: e.first_name,
      last_name: e.last_name,
      work_mail: e.work_mail || e.email
    })).filter((e:any) => !!e.id)
  } catch (error) {
    console.error('Error loading employees:', error)
  }
}

// Lifecycle
onMounted(() => {
  const route = useRoute()
  loadEmployees().then(() => {
    const qEmp = route.query.employee as string | undefined
    if (qEmp && !form.value.employee) {
      form.value.employee = qEmp
    }
  })
})
</script>
