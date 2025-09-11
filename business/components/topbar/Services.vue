<template>

  <div ref="dropdownContainer" class="relative">
    
    <!-- Phần icon để kích hoạt dropdown -->
    <div 
      class="flex items-center p-2 cursor-pointer rounded-full hover:bg-gray-100" 
      @click="toggleDetail"
    >
      <IconServices width="24" height="24" class="text-primary" />
    </div>
       
    <!-- Dropdown menu, chỉ hiện khi isCollapse = false -->
    <div 
      v-if="!isCollapse" 
      class="absolute top-full right-0 mt-2 w-64 grid grid-cols-3 gap-2 text-sm p-3 bg-white shadow-lg border border-gray-200 rounded-lg z-50"
      @click.stop
    >
      <NuxtLink to="/websites" class="flex flex-col items-center justify-center p-2 rounded-lg hover:bg-gray-100 transition-colors text-center">
        <IconWebsite width="28" height="28" class="text-primary"/>
        <span class="mt-1 text-gray-700">Website</span>
      </NuxtLink>
      <NuxtLink to="/e-commerce" class="flex flex-col items-center justify-center p-2 rounded-lg hover:bg-gray-100 transition-colors text-center">
        <IconEComerce width="28" height="28" class="text-primary"/>
        <span class="mt-1 text-gray-700">{{ t('E_commerce') }}</span>
      </NuxtLink>
      <NuxtLink to="/hrm" class="flex flex-col items-center justify-center p-2 rounded-lg hover:bg-gray-100 transition-colors text-center">
        <IconHumanResource width="28" height="28" class="text-primary"/>
        <span class="mt-1 text-gray-700">{{ t('Human_resources') }}</span>
      </NuxtLink>
      <NuxtLink to="/va" class="flex flex-col items-center justify-center p-2 rounded-lg hover:bg-gray-100 transition-colors text-center">
        <IconCRM width="28" height="28" class="text-primary"/>
        <span class="mt-1 text-gray-700">{{ t('Virtual_assistants') }}</span>
      </NuxtLink>
      <NuxtLink to="/knowledge" class="flex flex-col items-center justify-center p-2 rounded-lg hover:bg-gray-100 transition-colors text-center">
        <IconCafe width="28" height="28" class="text-primary"/>
        <span class="mt-1 text-gray-700">{{ t('Knowledge') }}</span>
      </NuxtLink>
    </div>
  </div> <!-- Thẻ đóng này tương ứng với thẻ mở <div ref="dropdownContainer" ...> -->
</template>

<script setup>
import { ref, onMounted, onUnmounted } from 'vue';
import { useI18n } from 'vue-i18n';
import IconServices from '@/assets/icons/services.svg';
import IconWebsite from '@/assets/icons/website.svg';
import IconEComerce from '@/assets/icons/e-commerce.svg';
import IconHumanResource from '@/assets/icons/human-resource.svg';
import IconCRM from '@/assets/icons/crm.svg';
import IconCafe from '@/assets/icons/cafe.svg';

const { t } = useI18n();
const isCollapse = ref(true);

const dropdownContainer = ref(null);

const toggleDetail = () => {
  isCollapse.value = !isCollapse.value;
};

const handleClickOutside = (event) => {
  if (dropdownContainer.value && !dropdownContainer.value.contains(event.target)) {
    isCollapse.value = true;
  }
};

onMounted(() => {
  document.addEventListener("click", handleClickOutside);
});

onUnmounted(() => {
  document.removeEventListener("click", handleClickOutside);
});
</script>