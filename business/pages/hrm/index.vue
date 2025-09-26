<template>
  <div class="flex flex-col h-screen pt-20 px-5">
    <!-- Page Header -->
    <div class="flex flex-row justify-between items-center mb-5">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">
          {{ $t("HRM Dashboard") }}
        </h1>
        <p class="text-gray-600">
          {{ $t("Overview of your human resources management") }}
        </p>
      </div>
    </div>

    <!-- Stats Cards -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 mb-6">
      <DashboardInfoCard
        :title="$t('Total Employees')"
        :value="employeeStats.total"
        :percentage="employeeStats.growth"
        status="positive"
        :iconComponent="IconUsers"
        bgClass="bg-blue-50"
        textClass="text-blue-800"
        iconClass="text-blue-600"
      />

      <DashboardInfoCard
        :title="$t('Active Contracts')"
        :value="contractStats.active"
        :percentage="contractStats.growth"
        status="positive"
        :iconComponent="IconContracts"
        bgClass="bg-green-50"
        textClass="text-green-800"
        iconClass="text-green-600"
      />

      <DashboardInfoCard
        :title="$t('Departments')"
        :value="departmentStats.total"
        :iconComponent="IconOffices"
        bgClass="bg-purple-50"
        textClass="text-purple-800"
        iconClass="text-purple-600"
      />

      <DashboardInfoCard
        :title="$t('New This Month')"
        :value="employeeStats.newThisMonth"
        :percentage="employeeStats.monthlyGrowth"
        status="positive"
        :iconComponent="IconNewEmployee"
        bgClass="bg-orange-50"
        textClass="text-orange-800"
        iconClass="text-orange-600"
      />
    </div>

    <!-- Content Grid -->
    <div class="flex-1 grid grid-cols-1 lg:grid-cols-2 gap-6">
      <!-- Recent Activities -->
      <div class="bg-white rounded-lg shadow p-6">
        <div class="flex items-center justify-between mb-4">
          <h3 class="text-lg font-semibold text-gray-800">
            {{ $t("Recent Activities") }}
          </h3>
          <el-button text type="primary" size="small">
            {{ $t("View All") }}
          </el-button>
        </div>

        <div class="space-y-3">
          <div
            v-for="activity in recentActivities"
            :key="activity.id"
            class="flex items-center p-3 bg-gray-50 rounded-lg"
          >
            <div class="flex-shrink-0 mr-3">
              <component
                :is="getActivityIcon(activity.type)"
                class="w-5 h-5 text-gray-600"
              />
            </div>
            <div class="flex-1 min-w-0">
              <p class="text-sm font-medium text-gray-900 truncate">
                {{ activity.title }}
              </p>
              <p class="text-sm text-gray-500">
                {{ formatDate(activity.date) }}
              </p>
            </div>
          </div>
        </div>

        <div
          v-if="recentActivities.length === 0"
          class="text-center py-8 text-gray-500"
        >
          <p>{{ $t("No recent activities") }}</p>
        </div>
      </div>

      <!-- Quick Actions -->
      <div class="bg-white rounded-lg shadow p-6">
        <h3 class="text-lg font-semibold text-gray-800 mb-4">
          {{ $t("Quick Actions") }}
        </h3>

        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <el-button
            v-if="canCreateEmployee"
            type="primary"
            :icon="IconUsers"
            class="justify-start"
            @click="navigateToEmployees"
          >
            {{ $t("Add Employee") }}
          </el-button>

          <el-button
            v-if="canViewContracts"
            :icon="IconContracts"
            class="justify-start"
            @click="navigateToContracts"
          >
            {{ $t("View Contracts") }}
          </el-button>

          <el-button
            v-if="canManageOrganization"
            :icon="IconOffices"
            class="justify-start"
            @click="navigateToOrganization"
          >
            {{ $t("Organization Chart") }}
          </el-button>

          <el-button
            :icon="IconReports"
            class="justify-start"
            @click="navigateToReports"
          >
            {{ $t("HR Reports") }}
          </el-button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from "vue";
import { useI18n } from "vue-i18n";
import { useRouter } from "vue-router";
import { useOauthStore } from "@/stores/oauth";

// Icons
import IconUsers from "~/assets/icons/users.svg";
import IconOffices from "~/assets/icons/businesses.svg";
import IconContracts from "~/assets/icons/file.svg";
import IconNewEmployee from "~/assets/icons/plus-circle.svg";
import IconReports from "~/assets/icons/search.svg";

// Types
interface Activity {
  id: number;
  type: string;
  title: string;
  date: Date;
}

definePageMeta({
  layout: "hrm",
});

const { t } = useI18n();
const router = useRouter();
const oauthStore = useOauthStore();

// Reactive data
const employeeStats = ref({
  total: 0,
  growth: 0,
  newThisMonth: 0,
  monthlyGrowth: 0,
});

const contractStats = ref({
  active: 0,
  growth: 0,
});

const departmentStats = ref({
  total: 0,
});

const recentActivities = ref<Activity[]>([]);

// Computed permissions
const canCreateEmployee = computed(() => {
  return oauthStore.hasOneOfScopes(["employees:edit"]);
});

const canViewContracts = computed(() => {
  return oauthStore.hasOneOfScopes(["contracts:view", "contracts:edit"]);
});

const canManageOrganization = computed(() => {
  return oauthStore.hasOneOfScopes(["organization:view", "organization:edit"]);
});

// Methods
const loadDashboardData = async () => {
  try {
    // Mock data - in real implementation, fetch from API
    employeeStats.value = {
      total: 156,
      growth: 12.5,
      newThisMonth: 8,
      monthlyGrowth: 15.2,
    };

    contractStats.value = {
      active: 142,
      growth: 8.3,
    };

    departmentStats.value = {
      total: 12,
    };

    recentActivities.value = [
      {
        id: 1,
        type: "employee_added",
        title: t("New employee John Doe added"),
        date: new Date("2025-09-25"),
      },
      {
        id: 2,
        type: "contract_updated",
        title: t("Contract updated for Jane Smith"),
        date: new Date("2025-09-24"),
      },
      {
        id: 3,
        type: "department_created",
        title: t("New department Marketing created"),
        date: new Date("2025-09-23"),
      },
    ];
  } catch (error) {
    console.error("Error loading dashboard data:", error);
  }
};

const getActivityIcon = (type: string) => {
  switch (type) {
    case "employee_added":
      return IconUsers;
    case "contract_updated":
      return IconContracts;
    case "department_created":
      return IconOffices;
    default:
      return IconUsers;
  }
};

const formatDate = (date: Date | string) => {
  if (!date) return "";
  return new Date(date).toLocaleDateString("vi-VN", {
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
  });
};

// Navigation methods
const navigateToEmployees = () => {
  router.push("/hrm/employees");
};

const navigateToContracts = () => {
  router.push("/hrm/contracts");
};

const navigateToOrganization = () => {
  router.push("/hrm/organization");
};

const navigateToReports = () => {
  // Future implementation
  console.log("Navigate to reports");
};

// Lifecycle
onMounted(() => {
  loadDashboardData();
});
</script>
