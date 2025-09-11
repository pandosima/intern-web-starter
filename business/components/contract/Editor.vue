<template>
  <div class="flex flex-col pt-20 px-5 gap-4">
    <BackButton />
    <ModelForm
      :title="$t('contract_title')"
      :service="ContractService"
      :rules="rules"
      :default="current"
      :editable="true"
      @submit="onSubmit"
    >
      <template #default="{ current: scope }">
        <el-form-item :label="$t('employee')" prop="employee_id">
          <el-select v-model="scope.employee_id" placeholder="Chọn nhân viên">
            <el-option
              v-for="e in employees"
              :key="e.id"
              :label="e.first_name + ' ' + e.last_name"
              :value="e.id"
            />
          </el-select>
        </el-form-item>

        <el-form-item :label="$t('unit')" prop="unit_id">
          <el-select v-model="scope.unit_id" placeholder="Chọn phòng ban" clearable>
            <el-option
              v-for="u in units"
              :key="u.id"
              :label="u.name"
              :value="u.id"
            />
          </el-select>
        </el-form-item>

        <el-form-item :label="$t('contract_type')" prop="contract_type">
          <el-select v-model="scope.contract_type" placeholder="Chọn loại hợp đồng">
            <el-option label="Full-time" value="FULL_TIME" />
            <el-option label="Part-time" value="PART_TIME" />
            <el-option label="Internship" value="INTERNSHIP" />
          </el-select>
        </el-form-item>

        <el-form-item :label="$t('start_date')" prop="start_date">
          <el-date-picker
            v-model="scope.start_date"
            type="date"
            placeholder="Chọn ngày bắt đầu"
            :format="dateFormat"
            :value-format="dateFormat"
          />
        </el-form-item>

        <el-form-item :label="$t('end_date')" prop="end_date">
          <el-date-picker
            v-model="scope.end_date"
            type="date"
            placeholder="Chọn ngày kết thúc"
            :format="dateFormat"
            :value-format="dateFormat"
          />
        </el-form-item>
      </template>
    </ModelForm>
  </div>
</template>

<script setup>
import { ref, onMounted } from "vue";
import ContractService from "@/services/hrm/contract";
import EmployeeService from "@/services/hrm/employees";
import UnitService from "@/services/hrm/unit";

const dateFormat = "YYYY-MM-DD";

const employees = ref([]);
const units = ref([]);

// Object sẽ được ModelForm submit
const current = ref({
  employee_id: null,
  unit_id: null,
  contract_type: "FULL_TIME",
  start_date: null,
  end_date: null,
});

// Validation rules
const rules = {
  employee_id: [{ required: true, message: "Nhân viên bắt buộc", trigger: "change" }],
  contract_type: [{ required: true, message: "Loại hợp đồng bắt buộc", trigger: "change" }],
  start_date: [{ required: true, message: "Ngày bắt đầu bắt buộc", trigger: "change" }],
  end_date: [{ required: true, message: "Ngày kết thúc bắt buộc", trigger: "change" }],
};

// Fetch nhân viên và phòng ban
onMounted(async () => {
  try {
    employees.value = await EmployeeService.gets();
    units.value = await UnitService.gets();
  } catch (error) {
    console.error("Fetch error:", error);
  }
});

// Submit form
const onSubmit = async (formData) => {
  try {
    if (!formData.employee_id) throw new Error("employee_id is required");
    await ContractService.create(formData, formData.employee_id);
    alert("Tạo hợp đồng thành công!");
  } catch (err) {
    console.error(err);
    alert("Tạo hợp đồng thất bại");
  }
};
</script>
