<template>
    <div class="bg-white p-6 rounded-lg shadow-sm border border-gray-200">
        <h3 class="text-lg font-semibold text-gray-900 mb-4">Employee Status Distribution</h3>
        <div class="h-64 flex items-center justify-center">
            <canvas ref="chartCanvas" width="400" height="250"></canvas>
        </div>
        <div class="mt-4 grid grid-cols-2 gap-4">
            <div class="text-center">
                <div class="text-2xl font-bold text-green-600">{{ statusData.active }}</div>
                <div class="text-sm text-gray-500">Active</div>
            </div>
            <div class="text-center">
                <div class="text-2xl font-bold text-yellow-600">{{ statusData.onLeave }}</div>
                <div class="text-sm text-gray-500">On Leave</div>
            </div>
        </div>
    </div>
</template>

<script setup lang="ts">
interface Props {
    refreshTrigger?: number
}
const props = defineProps<Props>()

const chartCanvas = ref<HTMLCanvasElement>()

// Fake data
const statusData = ref({
    active: 9,
    onLeave: 1,
    inactive: 0
})

const drawChart = () => {
    if (!chartCanvas.value) return
    
    const ctx = chartCanvas.value.getContext('2d')
    if (!ctx) return

    const centerX = 200
    const centerY = 125
    const radius = 80

    // Clear canvas
    ctx.clearRect(0, 0, 400, 250)

    // Calculate angles
    const total = statusData.value.active + statusData.value.onLeave + statusData.value.inactive
    const activeAngle = (statusData.value.active / total) * 2 * Math.PI
    const onLeaveAngle = (statusData.value.onLeave / total) * 2 * Math.PI

    let currentAngle = -Math.PI / 2

    // Draw Active slice
    ctx.beginPath()
    ctx.moveTo(centerX, centerY)
    ctx.arc(centerX, centerY, radius, currentAngle, currentAngle + activeAngle)
    ctx.fillStyle = '#10B981' // green-500
    ctx.fill()

    currentAngle += activeAngle

    // Draw On Leave slice
    ctx.beginPath()
    ctx.moveTo(centerX, centerY)
    ctx.arc(centerX, centerY, radius, currentAngle, currentAngle + onLeaveAngle)
    ctx.fillStyle = '#F59E0B' // yellow-500
    ctx.fill()

    // Add labels
    ctx.fillStyle = '#374151'
    ctx.font = '14px sans-serif'
    ctx.textAlign = 'center'
    ctx.fillText('Employee Status', centerX, centerY + radius + 30)
}

watch(() => props.refreshTrigger, () => {
    // Simulate data refresh
    drawChart()
})

onMounted(() => {
    nextTick(() => {
        drawChart()
    })
})
</script>
