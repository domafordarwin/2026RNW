import { Controller } from "@hotwired/stimulus"
import Chart from "chart.js"

// 방사형 차트 컨트롤러
export default class extends Controller {
    static targets = ["canvas"]

    connect() {
        this.renderChart()
    }

    renderChart() {
        const canvas = this.canvasTarget
        const labels = JSON.parse(canvas.dataset.labels || '[]')
        const scores = JSON.parse(canvas.dataset.scores || '[]')

        // Chart.js 인스턴스 생성
        const ctx = canvas.getContext('2d')

        this.chart = new Chart(ctx, {
            type: 'radar',
            data: {
                labels: labels,
                datasets: [{
                    label: '내 점수 (%)',
                    data: scores,
                    backgroundColor: 'rgba(59, 130, 246, 0.2)',
                    borderColor: 'rgb(59, 130, 246)',
                    borderWidth: 2,
                    pointBackgroundColor: 'rgb(59, 130, 246)',
                    pointBorderColor: '#fff',
                    pointHoverBackgroundColor: '#fff',
                    pointHoverBorderColor: 'rgb(59, 130, 246)',
                    pointRadius: 5,
                    pointHoverRadius: 7
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    r: {
                        beginAtZero: true,
                        max: 100,
                        ticks: {
                            stepSize: 20,
                            callback: function (value) {
                                return value + '%'
                            },
                            font: {
                                size: 12
                            }
                        },
                        pointLabels: {
                            font: {
                                size: 14,
                                weight: 'bold'
                            },
                            color: '#1A2B4C'
                        },
                        grid: {
                            color: 'rgba(0, 0, 0, 0.1)'
                        },
                        angleLines: {
                            color: 'rgba(0, 0, 0, 0.1)'
                        }
                    }
                },
                plugins: {
                    legend: {
                        display: true,
                        position: 'bottom',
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
                                return context.label + ': ' + context.parsed.r.toFixed(1) + '%'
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
