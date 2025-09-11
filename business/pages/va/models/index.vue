<template>
  <div class="p-6 md:p-8">
    <!-- Header -->
    <div class="flex flex-col sm:flex-row justify-between sm:items-center gap-4 mb-6">
      <div>
        <h1 class="text-3xl font-bold text-gray-800">Models Management</h1>
        <p class="mt-1 text-gray-500">Manage, enable and disable models for your virtual assistant.</p>
      </div>
      <!-- MỚI: Thêm sự kiện click để mở modal upload -->
      <button @click="isUploadModalVisible = true" class="bg-blue-600 text-white font-semibold py-2 px-5 rounded-lg shadow-md hover:bg-blue-700 transition-colors duration-300 flex items-center justify-center">
        <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 mr-2" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
          <path stroke-linecap="round" stroke-linejoin="round" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-8l-4-4m0 0L8 8m4-4v12" />
        </svg>
        <span>Tải lên Model</span>
      </button>
    </div>

    <!-- MỚI: Khu vực Tìm kiếm và Lọc -->
    <div class="mb-8 flex flex-col sm:flex-row gap-4">
      <div class="relative flex-1">
        <input 
          type="text" 
          v-model="searchQuery" 
          placeholder="Tìm kiếm theo tên model..." 
          class="w-full pl-10 pr-4 py-2 border rounded-lg focus:ring-blue-500 focus:border-blue-500"
        />
        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
          <svg class="h-5 w-5 text-gray-400" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" /></svg>
        </div>
      </div>
      <select v-model="statusFilter" class="border rounded-lg px-4 py-2 bg-white focus:ring-blue-500 focus:border-blue-500">
        <option value="all">Tất cả trạng thái</option>
        <option value="active">Đang hoạt động</option>
        <option value="inactive">Không hoạt động</option>
        <option value="error">Bị lỗi</option>
        <option value="training">Đang huấn luyện</option>
      </select>
    </div>

    <!-- MỚI: v-for sử dụng filteredModels và thêm thông báo khi không có kết quả -->
    <div v-if="filteredModels.length > 0" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-8">
      <div v-for="model in filteredModels" :key="model.id" 
           class="bg-white rounded-xl shadow-lg flex flex-col transition-transform hover:-translate-y-1 duration-300">
        <!-- ... Nội dung card giữ nguyên ... -->
        <div class="p-5 flex-grow">
          <div class="flex justify-between items-start mb-2">
            <h3 class="text-lg font-bold text-gray-900 pr-2">{{ model.name }}</h3>
            <div class="flex-shrink-0 pt-1">
              <span class="w-4 h-4 rounded-full inline-block" :class="statusClass(model.status)"></span>
            </div>
          </div>
          <div class="text-sm text-gray-500 mb-4 space-y-1">
            <p>Ngày tạo: {{ model.createdAt }}</p>
            <p>Bot sử dụng: <span class="font-semibold text-gray-600">{{ model.botAssigned }}</span></p>
          </div>
          <div class="bg-gray-50 p-3 rounded-lg text-center">
            <span class="text-sm text-gray-600">Độ chính xác</span>
            <p class="text-2xl font-bold" :class="{'text-blue-600': model.status !== 'error', 'text-red-500': model.status === 'error'}">{{ model.accuracy }}%</p>
          </div>
        </div>
        <div class="bg-gray-50 px-5 py-3 flex justify-between items-center border-t border-gray-200 rounded-b-xl min-h-[60px]">
          <div>
            <button v-if="['inactive', 'error'].includes(model.status)" @click="handleLoadModel(model)" class="bg-green-500 text-white px-4 py-2 text-sm font-semibold rounded-md hover:bg-green-600">Kích hoạt</button>
            <button v-if="model.status === 'active'" @click="handleUnloadModel(model)" class="bg-gray-500 text-white px-4 py-2 text-sm font-semibold rounded-md hover:bg-gray-600">Vô hiệu hóa</button>
            <span v-if="model.status === 'training'" class="text-sm text-blue-600 font-semibold">Đang huấn luyện...</span>
            <button v-if="model.status.startsWith('loading')" disabled class="bg-gray-400 text-white px-4 py-2 text-sm font-semibold rounded-md inline-flex items-center cursor-not-allowed"><svg class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24"><circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle><path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path></svg>{{ model.status === 'loading-activate' ? 'Đang kích hoạt...' : 'Đang vô hiệu hóa...' }}</button>
            <span v-if="model.status === 'error'" class="text-sm text-red-500 font-semibold mr-2">Kích hoạt lỗi!</span>
          </div>
          <button @click="openDeleteConfirm(model)" class="text-gray-400 hover:text-red-600 transition-colors" title="Xóa Model"><svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" /></svg></button>
        </div>
      </div>
    </div>
    <div v-else class="text-center py-16 px-6 bg-white rounded-lg shadow">
      <h3 class="text-xl font-semibold text-gray-700">Không tìm thấy model nào</h3>
      <p class="text-gray-500 mt-2">Hãy thử thay đổi bộ lọc hoặc từ khóa tìm kiếm của bạn.</p>
    </div>

    <!-- Modal xác nhận xóa -->
    <div v-if="isDeleteModalVisible" class="fixed inset-0 bg-gray-600 bg-opacity-50 h-full w-full flex items-center justify-center z-50">
      <!-- ... Nội dung modal xóa giữ nguyên ... -->
      <div class="relative mx-auto p-5 border w-full max-w-md shadow-lg rounded-md bg-white">
        <div class="mt-3 text-center">
          <div class="mx-auto flex items-center justify-center h-12 w-12 rounded-full bg-red-100"><svg class="h-6 w-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"></path></svg></div>
          <h3 class="text-lg leading-6 font-medium text-gray-900 mt-2">Xác nhận Xóa Model</h3>
          <div class="mt-2 px-7 py-3"><p class="text-sm text-gray-500">Bạn có chắc chắn muốn xóa model <strong class="text-gray-700">{{ modelToDelete?.name }}</strong>? Hành động này không thể hoàn tác.</p></div>
          <div class="items-center px-4 py-3 gap-2 flex justify-center">
            <button @click="closeDeleteConfirm" class="px-4 py-2 bg-gray-200 text-gray-800 rounded-md hover:bg-gray-300 w-24">Hủy</button>
            <button @click="handleDeleteModel" class="px-4 py-2 bg-red-600 text-white rounded-md hover:bg-red-700 w-24">Xóa</button>
          </div>
        </div>
      </div>
    </div>

    <!-- MỚI: Modal Tải lên Model mới -->
    <div v-if="isUploadModalVisible" class="fixed inset-0 bg-gray-600 bg-opacity-50 h-full w-full flex items-center justify-center z-50">
      <div class="bg-white p-6 rounded-lg shadow-xl w-full max-w-lg">
        <h3 class="text-xl font-bold mb-4">Tải lên Model mới</h3>
        <form @submit.prevent="handleUploadModel">
          <div class="mb-4">
            <label for="modelName" class="block text-sm font-medium text-gray-700 mb-1">Tên Model:</label>
            <input id="modelName" v-model="newModelForm.name" type="text" placeholder="Ví dụ: SalesBot-v3.0" class="w-full p-2 border rounded-md" required />
          </div>
          <div class="mb-4">
            <label for="botAssigned" class="block text-sm font-medium text-gray-700 mb-1">Gán cho Bot (tùy chọn):</label>
            <input id="botAssigned" v-model="newModelForm.botAssigned" type="text" placeholder="Ví dụ: Bot Bán Hàng" class="w-full p-2 border rounded-md" />
          </div>
          <div class="flex justify-end gap-4 mt-6">
            <button type="button" @click="isUploadModalVisible = false" class="px-4 py-2 bg-gray-200 rounded-md hover:bg-gray-300">Hủy</button>
            <button type="submit" class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700">Tạo Model</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue';

definePageMeta({
  layout: "va", 
});

// MỚI: Giả lập thư viện toast notification.
// Trong dự án thật, bạn nên dùng thư viện như `vue-toastification`.
const toast = {
  success: (message: string) => alert(`✅ SUCCESS: ${message}`),
  error: (message: string) => alert(`❌ ERROR: ${message}`),
};

const models = ref([
  { id: 1, name: 'OrderBot-v2.1-intents', status: 'active', createdAt: '10/09/2025', botAssigned: 'Bot Bán Hàng', accuracy: 94.7 },
  { id: 2, name: 'SupportBot-v1.0-faq', status: 'inactive', createdAt: '05/08/2025', botAssigned: 'Bot Hỗ Trợ', accuracy: 89.2 },
  { id: 5, name: 'InvoiceReader-v1.2', status: 'training', createdAt: '11/09/2025', botAssigned: 'Bot Kế Toán', accuracy: 0 },
  { id: 3, name: 'GeneralChat-v3.5', status: 'inactive', createdAt: '01/07/2025', botAssigned: 'Không', accuracy: 91.5 },
  { id: 4, name: 'Failed-Training-Run', status: 'inactive', createdAt: '11/09/2025', botAssigned: 'Không', accuracy: 45.1 },
]);

// MỚI: State cho Tìm kiếm và Lọc
const searchQuery = ref('');
const statusFilter = ref('all');

// MỚI: State cho Modal Xóa
const isDeleteModalVisible = ref(false);
const modelToDelete = ref<any>(null);

// MỚI: State cho Modal Upload
const isUploadModalVisible = ref(false);
const newModelForm = ref({ name: '', botAssigned: '' });

const statusClass = computed(() => (status: string) => ({
  'bg-green-500': status === 'active',
  'bg-gray-400': status === 'inactive',
  'bg-red-500': status === 'error',
  'bg-blue-500 animate-pulse': status === 'training' || status.startsWith('loading'),
}));

// MỚI: computed property để tự động lọc danh sách
const filteredModels = computed(() => {
  return models.value.filter(model => {
    const matchesSearch = model.name.toLowerCase().includes(searchQuery.value.toLowerCase());
    const matchesFilter = statusFilter.value === 'all' || model.status === statusFilter.value;
    return matchesSearch && matchesFilter;
  });
});

const fakeApiCall = (duration: number, shouldFail: boolean = false) => {
  return new Promise((resolve, reject) => {
    setTimeout(() => {
      shouldFail ? reject(new Error("API Error")) : resolve({ success: true });
    }, duration);
  });
};

const handleLoadModel = async (model: any) => {
  const targetModel = models.value.find(m => m.id === model.id);
  if (!targetModel || !['inactive', 'error'].includes(targetModel.status)) return;
  targetModel.status = 'loading-activate';
  try {
    await fakeApiCall(1500, targetModel.name.includes('Failed'));
    targetModel.status = 'active';
    toast.success(`Đã kích hoạt model "${targetModel.name}"`);
  } catch (error) {
    targetModel.status = 'error';
    toast.error(`Kích hoạt model "${targetModel.name}" thất bại!`);
  }
};

const handleUnloadModel = async (model: any) => {
  const targetModel = models.value.find(m => m.id === model.id);
  if (!targetModel || targetModel.status !== 'active') return;
  targetModel.status = 'loading-deactivate';
  try {
    await fakeApiCall(1000);
    targetModel.status = 'inactive';
    toast.success(`Đã vô hiệu hóa model "${targetModel.name}"`);
  } catch (error) {
    targetModel.status = 'active';
    toast.error(`Vô hiệu hóa model "${targetModel.name}" thất bại!`);
  }
};

const openDeleteConfirm = (model: any) => {
  modelToDelete.value = model;
  isDeleteModalVisible.value = true;
};

const closeDeleteConfirm = () => {
  isDeleteModalVisible.value = false;
  modelToDelete.value = null;
};

const handleDeleteModel = async () => {
  if (!modelToDelete.value) return;
  try {
    await fakeApiCall(1000);
    const deletedModelName = modelToDelete.value.name;
    models.value = models.value.filter(m => m.id !== modelToDelete.value.id);
    closeDeleteConfirm();
    toast.success(`Đã xóa thành công model "${deletedModelName}"`);
  } catch (error) {
    toast.error("Xóa model thất bại. Vui lòng thử lại.");
  }
};

// MỚI: Hàm xử lý Upload
const handleUploadModel = async () => {
  try {
    // Mô phỏng quá trình upload và training
    await fakeApiCall(2500); 
    const newModel = {
      id: Date.now(),
      name: newModelForm.value.name,
      status: 'inactive', // Sau khi "training" xong thì chuyển sang inactive
      createdAt: new Date().toLocaleDateString('vi-VN'),
      botAssigned: newModelForm.value.botAssigned || 'Không',
      accuracy: Math.floor(Math.random() * (98 - 85 + 1) + 85) // Random độ chính xác
    };
    models.value.unshift(newModel);
    isUploadModalVisible.value = false;
    newModelForm.value = { name: '', botAssigned: '' };
    toast.success(`Đã tạo thành công model "${newModel.name}"`);
  } catch(error) {
    toast.error("Tạo model mới thất bại!");
  }
};
</script>