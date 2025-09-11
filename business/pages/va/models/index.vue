<template>
  <!-- Thay đổi: Thêm padding chung cho toàn bộ page -->
  <div class="p-6 md:p-8">
    
    <!-- FIX: Header được căn chỉnh lại bằng flexbox -->
    <div class="flex flex-col sm:flex-row justify-between sm:items-center gap-4 mb-6">
      <div>
        <h1 class="text-3xl font-bold text-gray-800">Quản lý Models</h1>
        <p class="mt-1 text-gray-500">Quản lý, kích hoạt và vô hiệu hóa các model cho trợ lý ảo của bạn.</p>
      </div>
      <button class="bg-blue-600 text-white font-semibold py-2 px-5 rounded-lg shadow-md hover:bg-blue-700 transition-colors duration-300 flex items-center justify-center">
        <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 mr-2" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
          <path stroke-linecap="round" stroke-linejoin="round" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-8l-4-4m0 0L8 8m4-4v12" />
        </svg>
        <span>Tải lên Model</span>
      </button>
    </div>

    <!-- Model Cards Grid -->
    <!-- Thay đổi: Tăng khoảng cách (gap) giữa các thẻ -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-8">
      
      <div v-for="model in models" :key="model.id" 
           class="bg-white rounded-xl shadow-lg flex flex-col transition-transform hover:-translate-y-1 duration-300">
        
        <!-- Thay đổi: Tách riêng phần body và footer của card để căn chỉnh dễ hơn -->
        <div class="p-5 flex-grow">
          <div class="flex justify-between items-start mb-2">
            <h3 class="text-lg font-bold text-gray-900 pr-2">{{ model.name }}</h3>
            <!-- FIX: Thêm class cho trạng thái training (hiệu ứng pulse) và inactive -->
            <div class="flex-shrink-0 pt-1">
              <span 
                class="w-4 h-4 rounded-full inline-block" 
                :class="{
                  'bg-green-500': model.status === 'active',
                  'bg-gray-400': model.status === 'inactive',
                  'bg-red-500': model.status === 'error',
                  'bg-blue-500 animate-pulse': model.status === 'training',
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
        
        <!-- Footer Card - Chứa các nút hành động -->
        <div class="bg-gray-50 px-5 py-3 flex justify-between items-center border-t border-gray-200 rounded-b-xl">
          <div>
            <!-- Nút hành động chính sẽ hiển thị ở đây -->
            <button v-if="model.status === 'inactive'" class="bg-green-500 text-white px-4 py-2 text-sm font-semibold rounded-md hover:bg-green-600 transition-colors">Kích hoạt</button>
            <button v-if="model.status === 'active'" class="bg-gray-500 text-white px-4 py-2 text-sm font-semibold rounded-md hover:bg-gray-600 transition-colors">Vô hiệu hóa</button>
            <span v-if="model.status === 'training'" class="text-sm text-blue-600 font-semibold">Đang huấn luyện...</span>
          </div>

          <!-- Nút xóa luôn ở bên phải -->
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

// Dữ liệu mẫu - Đã thêm trạng thái 'training'
const models = ref([
  { id: 1, name: 'OrderBot-v2.1-intents', status: 'active', createdAt: '10/09/2025', botAssigned: 'Bot Bán Hàng', accuracy: 94.7 },
  { id: 2, name: 'SupportBot-v1.0-faq', status: 'inactive', createdAt: '05/08/2025', botAssigned: 'Bot Hỗ Trợ', accuracy: 89.2 },
  { id: 5, name: 'InvoiceReader-v1.2', status: 'training', createdAt: '11/09/2025', botAssigned: 'Bot Kế Toán', accuracy: 0 },
  { id: 3, name: 'GeneralChat-v3.5', status: 'inactive', createdAt: '01/07/2025', botAssigned: 'Không', accuracy: 91.5 },
  { id: 4, name: 'Failed-Training-Run', status: 'error', createdAt: '11/09/2025', botAssigned: 'Không', accuracy: 45.1 },
]);
</script>