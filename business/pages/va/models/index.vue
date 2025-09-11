<template>
  <div class="p-6 md:p-8">
    <div class="flex flex-col sm:flex-row justify-between sm:items-center gap-4 mb-6">
      <div>
        <h1 class="text-3xl font-bold text-gray-800">Models Management</h1>
        <p class="mt-1 text-gray-500">Manage, enable and disable models for your virtual assistant.</p>
      </div>
      <button class="bg-blue-600 text-white font-semibold py-2 px-5 rounded-lg shadow-md hover:bg-blue-700 transition-colors duration-300 flex items-center justify-center">
        <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 mr-2" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
          <path stroke-linecap="round" stroke-linejoin="round" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-8l-4-4m0 0L8 8m4-4v12" />
        </svg>
        <span>Tải lên Model</span>
      </button>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-8">
      <div v-for="model in models" :key="model.id" 
           class="bg-white rounded-xl shadow-lg flex flex-col transition-transform hover:-translate-y-1 duration-300">
        
        <div class="p-5 flex-grow">
          <div class="flex justify-between items-start mb-2">
            <h3 class="text-lg font-bold text-gray-900 pr-2">{{ model.name }}</h3>
            <div class="flex-shrink-0 pt-1">
              <span 
                class="w-4 h-4 rounded-full inline-block" 
                :class="{
                  'bg-green-500': model.status === 'active',
                  'bg-gray-400': model.status === 'inactive',
                  'bg-red-500': model.status === 'error',
                  'bg-blue-500 animate-pulse': model.status === 'training' || model.status.startsWith('loading'), // MỚI: Dùng startsWith để bắt cả 2 trạng thái loading
                }"
                :title="`Trạng thái: ${model.status}`"
              ></span>
            </div>
          </div>
          
          <div class="text-sm text-gray-500 mb-4 space-y-1">
            <p>Ngày tạo: {{ model.createdAt }}</p>
            <p>Bot sử dụng: <span class="font-semibold text-gray-600">{{ model.botAssigned }}</span></p>
          </div>
          
          <div class="bg-gray-50 p-3 rounded-lg text-center">
            <span class="text-sm text-gray-600">Độ chính xác</span>
            <p class="text-2xl font-bold"
              :class="{
                'text-blue-600': model.status !== 'error',
                'text-red-500': model.status === 'error',
              }"
            >{{ model.accuracy }}%</p>
          </div>
        </div>
        
        <div class="bg-gray-50 px-5 py-3 flex justify-between items-center border-t border-gray-200 rounded-b-xl min-h-[60px]">
          <div>
            <!-- Nút Kích hoạt -->
            <button 
              v-if="model.status === 'inactive' || model.status === 'error'" 
              @click="handleLoadModel(model)"
              class="bg-green-500 text-white px-4 py-2 text-sm font-semibold rounded-md hover:bg-green-600 transition-colors">
              Kích hoạt
            </button>
            
            <!-- Nút Vô hiệu hóa (MỚI: Thêm sự kiện @click) -->
            <button 
              v-if="model.status === 'active'" 
              @click="handleUnloadModel(model)"
              class="bg-gray-500 text-white px-4 py-2 text-sm font-semibold rounded-md hover:bg-gray-600 transition-colors">
              Vô hiệu hóa
            </button>
            
            <span v-if="model.status === 'training'" class="text-sm text-blue-600 font-semibold">Đang huấn luyện...</span>

            <!-- Trạng thái Đang kích hoạt (MỚI: Đổi tên status) -->
            <button v-if="model.status === 'loading-activate'" disabled class="bg-gray-400 text-white px-4 py-2 text-sm font-semibold rounded-md inline-flex items-center cursor-not-allowed">
              <svg class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              Đang kích hoạt...
            </button>
            
            <!-- MỚI: Trạng thái Đang vô hiệu hóa -->
            <button v-if="model.status === 'loading-deactivate'" disabled class="bg-gray-400 text-white px-4 py-2 text-sm font-semibold rounded-md inline-flex items-center cursor-not-allowed">
              <svg class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              Đang vô hiệu hóa...
            </button>

            <!-- MỚI: Sửa lại, khi lỗi thì nút Kích hoạt sẽ hiện ra -->
             <span v-if="model.status === 'error'" class="text-sm text-red-500 font-semibold mr-2">Kích hoạt lỗi!</span>
          </div>

          <button class="text-gray-400 hover:text-red-600 transition-colors" title="Xóa Model">
            <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
              <path stroke-linecap="round" stroke-linejoin="round" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
            </svg>
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue';

definePageMeta({
  layout: "va", 
});

const models = ref([
  { id: 1, name: 'OrderBot-v2.1-intents', status: 'active', createdAt: '10/09/2025', botAssigned: 'Bot Bán Hàng', accuracy: 94.7 },
  { id: 2, name: 'SupportBot-v1.0-faq', status: 'inactive', createdAt: '05/08/2025', botAssigned: 'Bot Hỗ Trợ', accuracy: 89.2 },
  { id: 5, name: 'InvoiceReader-v1.2', status: 'training', createdAt: '11/09/2025', botAssigned: 'Bot Kế Toán', accuracy: 0 },
  { id: 3, name: 'GeneralChat-v3.5', status: 'inactive', createdAt: '01/07/2025', botAssigned: 'Không', accuracy: 91.5 },
  { id: 4, name: 'Failed-Training-Run', status: 'inactive', createdAt: '11/09/2025', botAssigned: 'Không', accuracy: 45.1 },
]);

const fakeApiCall = (duration: number, shouldFail: boolean = false) => {
  return new Promise((resolve, reject) => {
    setTimeout(() => {
      if (shouldFail) {
        reject(new Error("Mô phỏng lỗi API!"));
      } else {
        resolve({ success: true });
      }
    }, duration);
  });
};

const handleLoadModel = async (model: any) => {
  const targetModel = models.value.find(m => m.id === model.id);
  if (!targetModel || !['inactive', 'error'].includes(targetModel.status)) return;

  // MỚI: Đổi tên status
  targetModel.status = 'loading-activate';

  try {
    const shouldApiFail = targetModel.name.includes('Failed');
    await fakeApiCall(2000, shouldApiFail);
    targetModel.status = 'active';

  } catch (error) {
    console.error(error);
    targetModel.status = 'error';
  }
};

// MỚI: Thêm hàm xử lý cho việc Vô hiệu hóa
const handleUnloadModel = async (model: any) => {
  const targetModel = models.value.find(m => m.id === model.id);
  if (!targetModel || targetModel.status !== 'active') return;

  // 1. Cập nhật UI sang trạng thái loading-deactivate
  targetModel.status = 'loading-deactivate';

  try {
    // 2. Mô phỏng gọi API (nhanh hơn và không fail)
    await fakeApiCall(1500, false);

    // 3. Thành công, chuyển về inactive
    targetModel.status = 'inactive';

  } catch (error) {
    // 4. Thất bại, quay lại trạng thái active ban đầu
    console.error(error);
    targetModel.status = 'active';
  }
};
</script>