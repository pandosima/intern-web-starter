<template>
    <ContractEditor
      :defaultData="{
        employee_id: null,
        unit_id: null,
        contract_type: 'FULL_TIME',
        start_date: null,
        end_date: null
      }"
    />
  </template>
  
  <script setup lang="ts">
  definePageMeta({
    layout: 'hrm'
  })
  </script>
  