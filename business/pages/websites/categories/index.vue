<template>
  <div class="flex flex-col h-screen pt-20 px-5">
    <!-- Page Header -->
    <div class="flex flex-row justify-between items-center mb-5">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">
          {{ $t("Article Categories") }}
        </h1>
        <p class="text-gray-600">
          {{ $t("Manage article categories for your websites") }}
        </p>
      </div>
      <el-button
        v-if="canEdit"
        type="primary"
        :icon="Plus"
        @click="createCategory"
      >
        {{ $t("New Category") }}
      </el-button>
    </div>

    <!-- Categories Table -->
    <div class="flex-1">
      <PaginationTable
        ref="tableRef"
        :service="CategoryService"
        :searchable="true"
        :multipleSelect="true"
        :canEditItems="canEdit"
        :canDeleteItems="canEdit"
        :allowExportToExcel="true"
        :allowExportToJson="true"
        @edit="editCategory"
        @create="createCategory"
      >
        <!-- Name Column -->
        <el-table-column
          :label="$t('Name')"
          prop="name"
          sortable
          min-width="200"
        >
          <template #default="scope">
            <div v-if="scope.row.name">
              <span class="font-medium">{{
                getLocalizedContent(scope.row.name)
              }}</span>
              <div
                v-if="hasMultipleLanguages(scope.row.name)"
                class="text-xs text-gray-500 mt-1"
              >
                {{ getAvailableLanguages(scope.row.name).join(", ") }}
              </div>
            </div>
            <span v-else class="text-gray-400 italic">{{ $t("No name") }}</span>
          </template>
        </el-table-column>

        <!-- Slug Column -->
        <el-table-column
          :label="$t('Slug')"
          prop="slug"
          sortable
          min-width="150"
        >
          <template #default="scope">
            <el-tag v-if="scope.row.slug" type="info" size="small">
              {{ scope.row.slug }}
            </el-tag>
            <span v-else class="text-gray-400 italic">{{ $t("No slug") }}</span>
          </template>
        </el-table-column>

        <!-- Description Column -->
        <el-table-column
          :label="$t('Description')"
          prop="description"
          min-width="250"
        >
          <template #default="scope">
            <span v-if="scope.row.description" class="text-sm">
              {{ truncateText(scope.row.description, 100) }}
            </span>
            <span v-else class="text-gray-400 italic">{{
              $t("No description")
            }}</span>
          </template>
        </el-table-column>

        <!-- Articles Count Column -->
        <el-table-column :label="$t('Articles')" width="100" align="center">
          <template #default="scope">
            <el-tag type="success" size="small">
              {{ scope.row.articles_count || 0 }}
            </el-tag>
          </template>
        </el-table-column>

        <!-- Created Date Column -->
        <el-table-column
          :label="$t('created_at')"
          prop="created_at"
          sortable
          width="120"
        >
          <template #default="scope">
            <span class="text-sm text-gray-600">
              {{ formatDate(scope.row.created_at) }}
            </span>
          </template>
        </el-table-column>

        <!-- Status Column -->
        <el-table-column :label="$t('Status')" width="100" align="center">
          <template #default="scope">
            <el-tag
              :type="scope.row.is_active ? 'success' : 'danger'"
              size="small"
            >
              {{
                scope.row.is_active
                  ? $t("ACCOUNT_STATUS_ACTIVE")
                  : $t("ACCOUNT_STATUS_DEACTIVE")
              }}
            </el-tag>
          </template>
        </el-table-column>
      </PaginationTable>
    </div>

    <!-- Category Editor Dialog -->
    <el-dialog
      v-model="showEditor"
      :title="isEditing ? $t('Edit Category') : $t('Create Category')"
      width="800px"
      :close-on-click-modal="false"
    >
      <WebsiteArticleCategoryDialogEditor
        v-if="showEditor"
        :defaultData="currentCategory"
        @saved="onCategorySaved"
        @cancelled="onEditorCancelled"
      />
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from "vue";
import { useI18n } from "vue-i18n";
import { Plus } from "@element-plus/icons-vue";
import { ElMessage, ElMessageBox } from "element-plus";
import { useOauthStore } from "@/stores/oauth";
import { useLocaleStore } from "@/stores/locale";
import { useArticleCategoriesStore } from "@/stores/websites/categories";
import CategoryService from "@/services/websites/category";

definePageMeta({
  layout: "websites",
});

const { t } = useI18n();
const oauthStore = useOauthStore();
const localeStore = useLocaleStore();
const categoriesStore = useArticleCategoriesStore();

// Reactive data
const tableRef = ref();
const showEditor = ref(false);
const currentCategory = ref(null);
const isEditing = ref(false);

// Computed properties
const canEdit = computed(() => {
  return oauthStore.hasOneOfScopes(["websites:sites:edit"]);
});

// Methods
const createCategory = () => {
  currentCategory.value = null;
  isEditing.value = false;
  showEditor.value = true;
};

const editCategory = (categoryId) => {
  // Find category from store or fetch it
  const category = categoriesStore.allCategories.find(
    (cat) => cat.id === categoryId
  );
  if (category) {
    currentCategory.value = { ...category };
    isEditing.value = true;
    showEditor.value = true;
  } else {
    // Fetch category if not in store
    CategoryService.get(categoryId)
      .then((response) => {
        currentCategory.value = response;
        isEditing.value = true;
        showEditor.value = true;
      })
      .catch((error) => {
        ElMessage.error(t("Failed to load category"));
        console.error("Error loading category:", error);
      });
  }
};

const onCategorySaved = (savedCategory) => {
  showEditor.value = false;
  currentCategory.value = null;

  // Force refresh by fetching fresh data
  CategoryService.fetch(true);

  // Note: Success message is already shown in DialogEditor
};

const onEditorCancelled = () => {
  showEditor.value = false;
  currentCategory.value = null;
};

// Utility methods
const getLocalizedContent = (content) => {
  if (!content) return "";

  const currentLocale = localeStore.currentLocale?.code || "en";

  if (typeof content === "string") {
    return content;
  }

  // Handle new API structure: { id, origin, translates: [] }
  if (content.origin) {
    // Try to find translation for current locale
    if (content.translates && Array.isArray(content.translates)) {
      const translation = content.translates.find(
        (t) => t.language === currentLocale
      );
      if (translation && translation.value) {
        return translation.value;
      }
    }
    // Fall back to origin
    return content.origin;
  }

  // Legacy support
  if (content.translates && content.translates[currentLocale]) {
    return content.translates[currentLocale];
  }

  if (content.content) {
    return content.content;
  }

  // Fallback to first available translation
  if (content.translates) {
    const firstLang = Object.keys(content.translates)[0];
    return content.translates[firstLang] || "";
  }

  return "";
};

const hasMultipleLanguages = (content) => {
  if (!content) return false;

  // New API structure: { origin, translates: [{ language, value }] }
  if (content.translates && Array.isArray(content.translates)) {
    return content.translates.length > 0;
  }

  // Legacy support
  if (content.translates && typeof content.translates === "object") {
    return Object.keys(content.translates).length > 1;
  }

  return false;
};

const getAvailableLanguages = (content) => {
  if (!content) return [];

  const languages = ["origin"]; // Always has origin

  // New API structure
  if (content.translates && Array.isArray(content.translates)) {
    content.translates.forEach((t) => {
      if (t.language && !languages.includes(t.language)) {
        languages.push(t.language);
      }
    });
  }
  // Legacy support
  else if (content.translates && typeof content.translates === "object") {
    languages.push(...Object.keys(content.translates));
  }

  return languages;
};

const truncateText = (text, maxLength) => {
  if (!text) return "";
  if (text.length <= maxLength) return text;
  return text.substring(0, maxLength) + "...";
};

const formatDate = (dateString) => {
  if (!dateString) return "";
  const date = new Date(dateString);
  return date.toLocaleDateString("vi-VN", {
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
    hour: "2-digit",
    minute: "2-digit",
  });
};

// Lifecycle
onMounted(() => {
  // Fetch categories when component mounts
  CategoryService.fetch();
});
</script>

<style scoped>
.text-2xl {
  font-size: 1.5rem;
  line-height: 2rem;
}

.font-bold {
  font-weight: 700;
}

.text-gray-800 {
  color: #1f2937;
}

.text-gray-600 {
  color: #4b5563;
}

.text-gray-400 {
  color: #9ca3af;
}

.text-gray-500 {
  color: #6b7280;
}

.italic {
  font-style: italic;
}
</style>
