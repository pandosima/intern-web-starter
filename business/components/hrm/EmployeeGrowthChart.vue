<template>
    <div class="bg-white p-6 rounded-lg shadow-sm border border-gray-200">
        <h3 class="text-lg font-semibold text-gray-900 mb-4">Employee Growth Trend</h3>
        <div class="h-64 flex items-center justify-center">
            <canvas ref="chartCanvas" width="400" height="250"></canvas>
        </div>
        <div class="mt-4 grid grid-cols-3 gap-4 text-center">
            <div>
                <div class="text-lg font-bold text-blue-600">{{ growthData.thisMonth }}</div>
                <div class="text-sm text-gray-500">This Month</div>
            </div>
            <div>
                <div class="text-lg font-bold text-green-600">{{ growthData.lastMonth }}</div>
                <div class="text-sm text-gray-500">Last Month</div>
            </div>
            <div>
                <div class="text-lg font-bold text-purple-600">+{{ growthData.growth }}%</div>
                <div class="text-sm text-gray-500">Growth</div>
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

// Fake growth data
const growthData = ref({
    thisMonth: 10,
    lastMonth: 8,
    growth: 25,
    months: ['Jun', 'Jul', 'Aug', 'Sep'],
    values: [6, 7, 8, 10]
})

const drawChart = () => {
    if (!chartCanvas.value) return
    
    const ctx = chartCanvas.value.getContext('2d')
    if (!ctx) return

    // Clear canvas
    ctx.clearRect(0, 0, 400, 250)

    // Chart dimensions
    const padding = 40
    const chartWidth = 400 - (padding * 2)
    const chartHeight = 200 - (padding * 2)
    const startX = padding
    const startY = padding
    const maxValue = Math.max(...growthData.value.values)

    // Draw grid lines
    ctx.strokeStyle = '#E5E7EB'
    ctx.lineWidth = 1
    for (let i = 0; i <= 5; i++) {
        const y = startY + (chartHeight / 5) * i
        ctx.beginPath()
        ctx.moveTo(startX, y)
        ctx.lineTo(startX + chartWidth, y)
        ctx.stroke()
    }

    // Draw line chart
    ctx.strokeStyle = '#3B82F6'
    ctx.lineWidth = 3
    ctx.beginPath()

    const stepX = chartWidth / (growthData.value.values.length - 1)
    
    for (let i = 0; i < growthData.value.values.length; i++) {
        const x = startX + (stepX * i)
        const y = startY + chartHeight - ((growthData.value.values[i] / maxValue) * chartHeight)
        
        if (i === 0) {
            ctx.moveTo(x, y)
        } else {
            ctx.lineTo(x, y)
        }

        // Draw dots
        ctx.fillStyle = '#3B82F6'
        ctx.beginPath()
        ctx.arc(x, y, 4, 0, 2 * Math.PI)
        ctx.fill()
    }
    ctx.stroke()

    // Draw labels
    ctx.fillStyle = '#374151'
    ctx.font = '12px sans-serif'
    ctx.textAlign = 'center'
    
    for (let i = 0; i < growthData.value.months.length; i++) {
        const x = startX + (stepX * i)
        ctx.fillText(growthData.value.months[i], x, startY + chartHeight + 20)
    }
}

watch(() => props.refreshTrigger, () => {
    // Simulate data refresh
    growthData.value.growth = Math.floor(Math.random() * 30) + 10
    drawChart()
})

onMounted(() => {
    nextTick(() => {
        drawChart()
    })
})
</script>
