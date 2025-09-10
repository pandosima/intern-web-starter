<template>
  <div class="flex flex-col items-center pt-20 px-2">
    <BackButton class="mb-5 self-start" />
    <el-card class="w-full max-w-6xl shadow-lg">
      <ModelForm
        :title="t('Product')"
        :service="ProductService"
        :rules="rules"
        :editable="canEdit"
        :default="defaultData"
        :nestedFields="nestedFields"
        contentType="multipart/form-data"
        ref="modelForm"
      >
        <template #default="{ editing, current }">
          <div class="flex flex-col gap-12 p-8">
            <!-- Thông tin cơ bản -->
            <div class="flex flex-col gap-4 border-b pb-8">
              <div class="text-lg font-semibold mb-2">{{ t('General information') }}</div>
              <el-form-item :label="t('Name')" prop="name">
                <ShortContentEditor
                  v-if="localeStore"
                  :editable="editing"
                  v-model="current.name"
                  :languages="localeStore.supportedLanguages"
                  :placeholder="t('default_place_holder')"
                />
              </el-form-item>
              <el-form-item :label="t('Unit')" prop="unit">
                <ShortContentEditor
                  v-if="localeStore"
                  :editable="editing"
                  v-model="current.unit"
                  :languages="localeStore.supportedLanguages"
                  :placeholder="t('default_place_holder')"
                />
              </el-form-item>
              <el-form-item :label="t('Description')" prop="description">
                <LongContentEditor
                  v-if="localeStore"
                  :editable="editing"
                  v-model="current.description"
                  :languages="localeStore.supportedLanguages"
                  :placeholder="t('Description')"
                />
              </el-form-item>
              <el-form-item :label="t('Categories')" prop="category_ids">
                <el-select
                  v-if="editing"
                  v-model="current.category_ids"
                  multiple
                  filterable
                  :placeholder="t('Pick_options')"
                >
                  <el-option
                    v-for="cat in categoriesStore.allCategories"
                    :key="cat.id"
                    :label="cat.name?.origin"
                    :value="cat.id"
                  />
                </el-select>
                <span v-else>
                  <span v-for="cat in current.categories" :key="cat.id">{{ cat.name?.origin }}</span>
                </span>
              </el-form-item>
            </div>
            <!-- Giá và kho -->
            <div class="flex flex-col gap-4 border-b pb-8">
              <div class="text-lg font-semibold mb-2">{{ t('Price & Stock') }}</div>
              <el-form-item :label="t('Price')" prop="price">
                <el-input-number
                  v-if="editing"
                  v-model="current.price"
                  :placeholder="t('Price')"
                  :min="0"
                />
                <span v-else>{{ current.price }}</span>
              </el-form-item>
              <el-form-item :label="t('In_stock')" prop="in_stock">
                <el-input-number
                  v-if="editing"
                  v-model="current.in_stock"
                  :placeholder="t('In_stock')"
                  :min="0"
                />
                <span v-else>{{ current.in_stock }}</span>
              </el-form-item>
              <el-form-item :label="t('VAT_rate')" prop="tax_rate">
                <el-input-number
                  v-if="editing"
                  v-model="current.tax_rate"
                  :min="0"
                  :max="100"
                />
                <span v-else>{{ current.tax_rate }}</span>
              </el-form-item>
            </div>
            <!-- Hình ảnh -->
            <div class="flex flex-col gap-4 border-b pb-8">
              <div class="text-lg font-semibold mb-2">{{ t('Images') }}</div>
              <el-form-item :label="t('Thumbnail')" prop="thumbnail">
                <ImageUploader
                  v-if="editing"
                  v-model="current.thumbnail"
                />
                <el-image
                  v-else
                  :src="current.thumbnail"
                  style="width: 60px; height: 60px"
                />
              </el-form-item>
              <el-form-item :label="t('Images')" prop="images">
                <ImageUploader
                  v-if="editing"
                  v-model="current.images"
                  multiple
                />
                <div v-else class="flex flex-wrap gap-2">
                  <el-image
                    v-for="img in current.images"
                    :key="img.id"
                    :src="img.image"
                    style="width: 60px; height: 60px"
                  />
                </div>
              </el-form-item>
            </div>
            <!-- Kích thước -->
            <div class="flex flex-col gap-4">
              <div class="text-lg font-semibold mb-2">{{ t('Dimensions') }}</div>
              <el-form-item :label="t('Weight')" prop="weight">
                <el-input-number
                  v-if="editing"
                  v-model="current.weight"
                  :min="0"
                />
                <span v-else>{{ current.weight }}</span>
              </el-form-item>
              <el-form-item :label="t('Length')" prop="length">
                <el-input-number
                  v-if="editing"
                  v-model="current.length"
                  :min="0"
                />
                <span v-else>{{ current.length }}</span>
              </el-form-item>
              <el-form-item :label="t('Width')" prop="width">
                <el-input-number
                  v-if="editing"
                  v-model="current.width"
                  :min="0"
                />
                <span v-else>{{ current.width }}</span>
              </el-form-item>
              <el-form-item :label="t('Height')" prop="height">
                <el-input-number
                  v-if="editing"
                  v-model="current.height"
                  :min="0"
                />
                <span v-else>{{ current.height }}</span>
              </el-form-item>
            </div>
          </div>
        </template>
      </ModelForm>
    </el-card>
  </div>
</template>


<script>
import { defineComponent, computed, ref } from 'vue';
import { useI18n } from 'vue-i18n';
import { useLocaleStore } from '@/stores/locale';
import { useProductCategoriesStore } from '@/stores/e-commerce/categories';
import ProductService from '@/services/e-commerce/product';
import { useOauthStore } from '@/stores/oauth';

export default defineComponent({
  name: 'ProductEditor',
  props: {
    defaultData: {
      type: Object,
      default: null
    }
  },
  setup(props) {
    const { t } = useI18n();
    const localeStore = useLocaleStore();
    const categoriesStore = useProductCategoriesStore();
    const oauthStore = useOauthStore();
    const nestedFields = ['name', 'unit', 'images', 'description'];
    const rules = {
      name: [
        { required: true, message: t('validate_error_required'), trigger: 'blur' }
      ],
      price: [
        { required: true, message: t('validate_error_required'), trigger: 'blur' }
      ]
    };
    const canEdit = computed(() => oauthStore.hasOneOfScopes(['ecommerce:products:edit']));
    const step = ref(0);
    return {
      t,
      localeStore,
      categoriesStore,
      ProductService,
      nestedFields,
      rules,
      canEdit,
      defaultData: props.defaultData,
      step
    };
  }
});
</script>