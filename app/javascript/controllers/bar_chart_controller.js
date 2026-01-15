import { Controller } from "@hotwired/stimulus"
import Chart from "chart.js"

// 막대 차트 컨트롤러
export default class extends Controller {
    static targets = ["canvas"]

    connect() {
        this.renderChart()
    }

    renderChart() {
        const canvas = this.canvasTarget
        const labels = JSON.parse(canvas.dataset.labels || '[]')
        const scores = JSON.parse(canvas.dataset.scores || '[]')

        if (labels.length === 0 || scores.length === 0) {
            return
        }

        const ctx = canvas.getContext('2d')

        this.chart = new Chart(ctx, {
            type: 'bar',
            data: {
                labels: labels,
                datasets: [{
                    label: '학급 평균 점수 (%)',
                    data: scores,
                    backgroundColor: 'rgba(59, 130, 246, 0.7)',
                    borderColor: 'rgb(59, 130, 246)',
                    borderWidth: 2,
                    borderRadius: 5
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    y: {
                        beginAtZero: true,
                        max: 100,
                        ticks: {
                            callback: function (value) {
                                return value + '%'
                            },
                            font: {
                                size: 12
                            }
                        },
                        grid: {
                            color: 'rgba(0, 0, 0, 0.05)'
                        }
                    },
                    x: {
                        grid: {
                            display: false
                        },
                        ticks: {
                            font: {
                                size: 13,
                                weight: 'bold'
                            },
                            color: '#1A2B4C'
                        }
                    }
                },
                plugins: {
                    legend: {
                        display: true,
                        position: 'top',
                        labels: {
                            font: {
                                size: 14
                            },
                            padding: 20
                        }
                    },
                    tooltip: {
                        callbacks: {
                            label: function (context) {
                                return '평균: ' + context.parsed.y.toFixed(1) + '%'
                            }
                        }
                    }
                }
            }
        })
    }

    disconnect() {
        if (this.chart) {
            this.chart.destroy()
        }
    }
}
