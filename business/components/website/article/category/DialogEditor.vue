<template>
  <div class="category-dialog-editor">
    <el-form
      ref="formRef"
      :model="formData"
      :rules="rules"
      label-width="120px"
      label-position="left"
      label-suffix=":"
      class="space-y-6"
    >
      <div class="grid grid-cols-12 gap-4 items-start">
        <!-- Name Field -->
        <div class="col-span-8">
          <el-form-item :label="$t('Name')" prop="name" class="mb-4">
            <ShortContentEditor
              v-if="localeStore"
              v-model="formData.name"
              :languages="localeStore.supportedLanguages"
              :placeholder="$t('Input here')"
              :editable="true"
              class="w-full"
            />
          </el-form-item>
        </div>

        <!-- Origin Field -->
        <div class="col-span-4">
          <el-form-item :label="$t('Origin')" class="mb-4">
            <el-select
              v-model="formData.origin"
              :placeholder="$t('Origin')"
              class="w-full"
            >
              <el-option label="Origin" value="origin" />
            </el-select>
          </el-form-item>
        </div>
      </div>

      <!-- Slug Field -->
      <el-form-item :label="$t('Slug')" prop="slug" class="mb-4">
        <el-input
          v-model="formData.slug"
          :placeholder="$t('Slug')"
          class="w-full"
        />
      </el-form-item>

      <!-- Description Field -->
      <el-form-item :label="$t('Description')" prop="description" class="mb-6">
        <el-input
          v-model="formData.description"
          :placeholder="$t('Description')"
          type="textarea"
          :autosize="{ minRows: 4, maxRows: 8 }"
          class="w-full"
        />
      </el-form-item>
    </el-form>

    <!-- Action Buttons -->
    <div class="flex justify-end gap-3 pt-4 border-t border-gray-200">
      <el-button @click="handleCancel" size="large" class="px-6">
        {{ $t("Cancel") }}
      </el-button>
      <el-button
        type="primary"
        :loading="saving"
        @click="handleSave"
        size="large"
        class="px-6 bg-red-600 hover:bg-red-700 border-red-600"
      >
        {{ isEditing ? $t("Update") : $t("Create") }}
      </el-button>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch } from "vue";
import { useI18n } from "vue-i18n";
import { ElMessage } from "element-plus";
import { useLocaleStore } from "@/stores/locale";
import CategoryService from "@/services/websites/category";

const props = defineProps({
  defaultData: {
    type: Object,
    default: null,
  },
});

const emit = defineEmits(["saved", "cancelled"]);

const { t } = useI18n();
const localeStore = useLocaleStore();

// Reactive data
const formRef = ref();
const saving = ref(false);

// Form data
const formData = ref({
  name: { origin: "" },
  slug: "",
  description: "",
  origin: "origin",
});

// Computed
const isEditing = computed(() => {
  return !!(props.defaultData && props.defaultData.id);
});

// Form validation rules
const rules = {
  name: [
    {
      required: true,
      validator: (rule, value, callback) => {
        if (!value || !value.origin || value.origin.trim() === "") {
          callback(new Error(t("validate_error_required")));
        } else {
          callback();
        }
      },
      trigger: "blur",
    },
  ],
  slug: [
    {
      pattern: /^[a-z0-9\-_]+$/i,
      message: t("validate_error_invalid_slug"),
      trigger: "blur",
    },
  ],
};

// Methods
const initializeForm = () => {
  if (props.defaultData) {
    formData.value = {
      id: props.defaultData.id,
      name: props.defaultData.name || { origin: "" },
      slug: props.defaultData.slug || "",
      description: props.defaultData.description || "",
      origin: props.defaultData.origin || "origin",
    };
  } else {
    formData.value = {
      name: { origin: "" },
      slug: "",
      description: "",
      origin: "origin",
    };
  }
};

const handleSave = async () => {
  if (!formRef.value) return;

  try {
    const valid = await formRef.value.validate();
    if (!valid) return;

    saving.value = true;

    let response;
    if (isEditing.value) {
      response = await CategoryService.update(formData.value);
    } else {
      response = await CategoryService.create(formData.value);
    }

    ElMessage.success(
      isEditing.value
        ? t("Category updated successfully")
        : t("Category created successfully")
    );

    emit("saved", response);
  } catch (error) {
    console.error("Error saving category:", error);

    let errorMessage = isEditing.value
      ? t("Failed to update category")
      : t("Failed to create category");

    if (error.response) {
      if (error.response.status === 401) {
        errorMessage = t("Authentication required. Please login again.");
      } else if (error.response.status === 403) {
        errorMessage = t(
          "You don't have permission to create/edit categories. Please contact your administrator."
        );
      } else if (error.response.status === 500) {
        errorMessage = t("Server error. Please try again later.");
      } else if (error.response.data && error.response.data.detail) {
        errorMessage += `: ${error.response.data.detail}`;
      } else if (
        error.response.data &&
        typeof error.response.data === "object"
      ) {
        const errorDetails = Object.entries(error.response.data)
          .map(
            ([key, value]) =>
              `${key}: ${Array.isArray(value) ? value.join(", ") : value}`
          )
          .join("; ");
        errorMessage += `: ${errorDetails}`;
      }
    } else if (error.message) {
      errorMessage += `: ${error.message}`;
    }

    ElMessage.error(errorMessage);
  } finally {
    saving.value = false;
  }
};

const handleCancel = () => {
  emit("cancelled");
};

// Watch for prop changes
watch(
  () => props.defaultData,
  () => {
    initializeForm();
  },
  { immediate: true, deep: true }
);

// Initialize form
initializeForm();
</script>

<style scoped>
.category-dialog-editor {
  padding: 24px;
}

.space-y-6 > * + * {
  margin-top: 1.5rem;
}

.grid {
  display: grid;
}

.grid-cols-12 {
  grid-template-columns: repeat(12, minmax(0, 1fr));
}

.col-span-8 {
  grid-column: span 8 / span 8;
}

.col-span-4 {
  grid-column: span 4 / span 4;
}

.gap-4 {
  gap: 1rem;
}

.items-start {
  align-items: flex-start;
}

.w-full {
  width: 100%;
}

.mb-4 {
  margin-bottom: 1rem;
}

.mb-6 {
  margin-bottom: 1.5rem;
}

.pt-4 {
  padding-top: 1rem;
}

.border-t {
  border-top-width: 1px;
}

.border-gray-200 {
  border-color: #e5e7eb;
}

.px-6 {
  padding-left: 1.5rem;
  padding-right: 1.5rem;
}

:deep(.el-form-item__label) {
  font-weight: 500;
  color: #374151;
}

:deep(.el-button--primary) {
  background-color: #dc2626;
  border-color: #dc2626;
}

:deep(.el-button--primary:hover) {
  background-color: #b91c1c;
  border-color: #b91c1c;
}

:deep(.el-input__wrapper) {
  box-shadow: 0 0 0 1px #d1d5db inset;
  border-radius: 6px;
}

:deep(.el-input__wrapper:hover) {
  box-shadow: 0 0 0 1px #9ca3af inset;
}

:deep(.el-input__wrapper.is-focus) {
  box-shadow: 0 0 0 2px #dc2626 inset;
}

:deep(.el-textarea__inner) {
  box-shadow: 0 0 0 1px #d1d5db inset;
  border-radius: 6px;
  border: none;
}

:deep(.el-textarea__inner:hover) {
  box-shadow: 0 0 0 1px #9ca3af inset;
}

:deep(.el-textarea__inner:focus) {
  box-shadow: 0 0 0 2px #dc2626 inset;
}
</style>
