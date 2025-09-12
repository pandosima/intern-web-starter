<!-- Old code - commented out
<template>
  <div class="flex flex-col justify-center pt-20 px-5 gap-2">
    <BackButton />
    <p>Todo: Implement the form to create site, manage menus and site content, routes, site deployement. </p>
  </div>
</template>

<script setup lang="ts">
const props = defineProps({
	defaultData: {
		type: Object,
		default: null
	},
});
</script>
-->

<!-- New Site Editor Implementation -->
<template>
  <div class="p-6">
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-gray-900">
        {{ siteId ? $t('Edit_Site') : $t('Create_New_Site') }}
      </h1>
      <p class="text-gray-600 mt-2">
        {{ $t('Fill_in_the_details_to_create_or_edit_a_website') }}
      </p>
    </div>

    <el-form
      ref="formRef"
      :model="formData"
      :rules="rules"
      label-width="140px"
      label-position="left"
      @submit.prevent="handleSubmit"
    >
      <el-card class="mb-6">
        <template #header>
          <h3 class="text-lg font-semibold">{{ $t('Basic_Information') }}</h3>
        </template>

        <el-form-item :label="$t('Domain_Name')" prop="domain_name" required>
          <el-input
            v-model="formData.domain_name"
            :placeholder="$t('Enter_domain_name')"
            :disabled="!!siteId"
          />
          <div class="text-sm text-gray-500 mt-1">
            {{ $t('Domain_name_cannot_be_changed_after_creation') }}
          </div>
        </el-form-item>

        <el-form-item :label="$t('Site_Title')" prop="title" required>
          <el-input
            v-model="formData.title"
            :placeholder="$t('Enter_site_title')"
          />
        </el-form-item>

        <el-form-item :label="$t('Site_Description')" prop="description">
          <el-input
            v-model="formData.description"
            type="textarea"
            :rows="3"
            :placeholder="$t('Enter_site_description')"
          />
        </el-form-item>

        <el-form-item :label="$t('Site_Keywords')" prop="keywords">
          <el-input
            v-model="formData.keywords"
            :placeholder="$t('Enter_keywords_separated_by_commas')"
          />
        </el-form-item>

        <el-form-item :label="$t('Site_Status')" prop="status" required>
          <el-select v-model="formData.status" :placeholder="$t('Select_status')">
            <el-option
              v-for="(label, value) in statusOptions"
              :key="value"
              :label="label"
              :value="parseInt(value)"
            />
          </el-select>
        </el-form-item>
      </el-card>

      <!-- Media & Template -->
      <el-card class="mb-6">
        <template #header>
          <h3 class="text-lg font-semibold">{{ $t('Media_and_Template') }}</h3>
        </template>

        <el-form-item :label="$t('Site_Icon')" prop="icon">
          <el-upload
            ref="iconUploadRef"
            :auto-upload="false"
            :show-file-list="false"
            :on-change="handleIconChange"
            accept="image/*"
            class="icon-uploader"
          >
            <div class="icon-upload-area">
              <img v-if="iconPreview" :src="iconPreview" class="icon-preview" />
              <div v-else class="icon-placeholder">
                <el-icon class="icon-placeholder-icon"><Plus /></el-icon>
                <div class="text-sm text-gray-500 mt-2">{{ $t('Upload_Icon') }}</div>
              </div>
            </div>
          </el-upload>
          <div class="text-sm text-gray-500 mt-1">
            {{ $t('Recommended_size_64x64_pixels') }}
          </div>
        </el-form-item>

        <el-form-item :label="$t('Template_File')" prop="template">
          <el-upload
            ref="templateUploadRef"
            :auto-upload="false"
            :show-file-list="true"
            :on-change="handleTemplateChange"
            :file-list="templateFileList"
            accept=".zip,.tar,.tar.gz"
          >
            <el-button type="primary">
              <el-icon><UploadFilled /></el-icon>
              {{ $t('Upload_Template') }}
            </el-button>
          </el-upload>
          <div class="text-sm text-gray-500 mt-1">
            {{ $t('Upload_website_template_file') }}
          </div>
        </el-form-item>

        <el-form-item :label="$t('Template_Settings')" prop="template_settings">
          <el-input
            v-model="templateSettingsString"
            type="textarea"
            :rows="4"
            :placeholder="$t('Enter_template_settings_JSON')"
            @input="handleTemplateSettingsChange"
          />
          <div class="text-sm text-gray-500 mt-1">
            {{ $t('JSON_format_for_template_configuration') }}
          </div>
        </el-form-item>
      </el-card>

      <!-- Actions -->
      <div class="flex justify-end space-x-3">
        <el-button @click="handleCancel">
          {{ $t('Site_Cancel') }}
        </el-button>
        <el-button 
          type="primary" 
          @click="handleSubmit"
          :loading="isSubmitting"
        >
          {{ siteId ? $t('Update_Site') : $t('Create_Site') }}
        </el-button>
      </div>
    </el-form>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Plus, UploadFilled } from '@element-plus/icons-vue'
import { useI18n } from 'vue-i18n'
import WebsiteService from '~/services/website'

const { t } = useI18n()
const router = useRouter()
const route = useRoute()

const props = defineProps({
  defaultData: {
    type: Object,
    default: () => ({})
  }
})

const siteId = computed(() => route.params.id)

const formRef = ref()
const iconUploadRef = ref()
const templateUploadRef = ref()
const isSubmitting = ref(false)

const formData = ref({
  domain_name: null,
  title: null,
  description: null,
  keywords: null,
  icon: null,
  template: null,
  template_settings: null,
  status: 0
})

const iconPreview = ref(null)
const templateFileList = ref([])
const templateSettingsString = ref('')

const statusOptions = {
  0: t('Draft'),
  1: t('Published'),
  2: t('Unpublished')
}

const rules = {
  domain_name: [
    { required: true, message: t('Domain_name_is_required'), trigger: 'blur' },
    { 
      pattern: /^[a-zA-Z0-9-]+(\.[a-zA-Z0-9-]+)*\.[a-zA-Z]{2,}$/, 
      message: t('Please_enter_valid_domain_name'), 
      trigger: 'blur' 
    }
  ],
  title: [
    { required: true, message: t('Title_is_required'), trigger: 'blur' },
    { min: 3, max: 255, message: t('Title_length_should_be_3_to_255_characters'), trigger: 'blur' }
  ],
  status: [
    { required: true, message: t('Status_is_required'), trigger: 'change' }
  ]
}

const handleIconChange = (file) => {
  formData.value.icon = file.raw
  
  // Create preview
  const reader = new FileReader()
  reader.onload = (e) => {
    iconPreview.value = e.target.result
  }
  reader.readAsDataURL(file.raw)
}

const handleTemplateChange = (file, fileList) => {
  formData.value.template = file.raw
  templateFileList.value = fileList
}

const handleTemplateSettingsChange = (value) => {
  try {
    if (value.trim()) {
      formData.value.template_settings = JSON.parse(value)
    } else {
      formData.value.template_settings = null
    }
  } catch (error) {
    // Keep the string value if JSON is invalid
    formData.value.template_settings = value
  }
}

const handleSubmit = async () => {
  try {
    await formRef.value.validate()
    
    isSubmitting.value = true
    
    const submitData = new FormData()
    
    // Add text fields
    Object.keys(formData.value).forEach(key => {
      if (key === 'template_settings' && formData.value[key]) {
        submitData.append(key, JSON.stringify(formData.value[key]))
      } else if (formData.value[key] !== null && formData.value[key] !== undefined) {
        submitData.append(key, formData.value[key])
      }
    })
    
    let response
    if (siteId.value) {
      response = await WebsiteService.updateSite(siteId.value, submitData)
    } else {
      response = await WebsiteService.createSite(submitData)
    }
    
    ElMessage.success(
      siteId.value ? t('Site_updated_successfully') : t('Site_created_successfully')
    )
    
    router.push('/websites/sites')
    
  } catch (error) {
    console.error('Submit error:', error)
    ElMessage.error(t('An_error_occurred_while_saving'))
  } finally {
    isSubmitting.value = false
  }
}

const handleCancel = async () => {
  try {
    await ElMessageBox.confirm(
      t('Are_you_sure_you_want_to_cancel_Changes_will_be_lost'),
      t('Confirm'),
      {
        confirmButtonText: t('Yes'),
        cancelButtonText: t('No'),
        type: 'warning'
      }
    )
    router.push('/websites/sites')
  } catch {
    // User cancelled
  }
}

const loadSiteData = async () => {
  if (!siteId.value) return
  
  try {
    const site = await WebsiteService.getSite(siteId.value)
    
    formData.value = {
      domain_name: site.domain_name,
      title: site.title,
      description: site.description,
      keywords: site.keywords,
      icon: null, // File will be handled separately
      template: null, // File will be handled separately
      template_settings: site.template_settings,
      status: site.status
    }
    
    // Handle template settings display
    if (site.template_settings) {
      templateSettingsString.value = JSON.stringify(site.template_settings, null, 2)
    }
    
    // Handle existing icon preview
    if (site.icon) {
      iconPreview.value = site.icon
    }
    
  } catch (error) {
    console.error('Error loading site:', error)
    ElMessage.error(t('Error_loading_site_data'))
  }
}

// Initialize form data
onMounted(() => {
  // Set default data from props
  if (props.defaultData) {
    Object.assign(formData.value, props.defaultData)
  }
  
  // Load existing site data if editing
  if (siteId.value) {
    loadSiteData()
  }
})

// Watch for template settings changes
watch(() => formData.value.template_settings, (newVal) => {
  if (newVal && typeof newVal === 'object') {
    templateSettingsString.value = JSON.stringify(newVal, null, 2)
  }
}, { deep: true })
</script>

<style scoped>
.icon-uploader .icon-upload-area {
  width: 80px;
  height: 80px;
  border: 2px dashed #d9d9d9;
  border-radius: 6px;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-direction: column;
  transition: border-color 0.3s;
}

.icon-uploader .icon-upload-area:hover {
  border-color: #409eff;
}

.icon-preview {
  width: 76px;
  height: 76px;
  object-fit: cover;
  border-radius: 4px;
}

.icon-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
}

.icon-placeholder-icon {
  font-size: 24px;
  color: #8c939d;
}

:deep(.el-card__header) {
  padding: 16px 20px;
  border-bottom: 1px solid #ebeef5;
}

:deep(.el-card__body) {
  padding: 20px;
}

:deep(.el-form-item__label) {
  font-weight: 500;
  color: #303133;
}

:deep(.el-textarea__inner) {
  font-family: 'Monaco', 'Menlo', 'Ubuntu Mono', monospace;
}
</style>
