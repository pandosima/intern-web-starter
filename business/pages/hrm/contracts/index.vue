<template>
  <div class="flex flex-col justify-center pt-20 px-5 gap-2">
    <PaginationTable
      :service="ContractService"
      :pageSize="10"
      :canEditItems="canEdit"
      :canDeleteItems="canEdit"
      :canAddItems="canEdit"
      :multipleSelect="canEdit"
      :allowExportToExcel="true"
      :allowExportToJson="true"
      :searchable="true"
    >
      <el-table-column :label="$t('employee')" min-width="180">
        <template #default="scope">
          {{ scope.row.employee?.first_name }} {{ scope.row.employee?.last_name }}
        </template>
      </el-table-column>

      <el-table-column :label="$t('unit')" min-width="180">
        <template #default="scope">
          {{ scope.row.unit?.name }}
        </template>
      </el-table-column>

      <el-table-column prop="contract_type" :label="$t('contract_type')" min-width="150" sortable />

      <el-table-column :label="$t('start_date')" min-width="150" sortable>
        <template #default="scope">
          {{ formatDate(scope.row.start_date) }}
        </template>
      </el-table-column>

      <el-table-column :label="$t('end_date')" min-width="150" sortable>
        <template #default="scope">
          {{ formatDate(scope.row.end_date) }}
        </template>
      </el-table-column>
    </PaginationTable>
  </div>
</template>

<script setup>
import { computed } from 'vue';
import { useOauthStore } from '@/stores/oauth';
import ContractService from '@/services/hrm/contract';
import { formatDate } from '@/utils/time';

definePageMeta({ layout: 'hrm' });

const oauthStore = useOauthStore();
const canEdit = computed(() => oauthStore.hasOneOfScopes(['contracts:edit']));

ContractService.gets({ page: 1, page_size: 10 }).then(res => {
  console.log("ContractService.gets data:", res);
});
</script>
