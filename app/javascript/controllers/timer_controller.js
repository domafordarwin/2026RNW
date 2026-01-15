import { Controller } from "@hotwired/stimulus"

// 타이머 컨트롤러
export default class extends Controller {
    static values = {
        timeLimit: Number,    // 제한 시간 (초)
        startedAt: Number     // 시작 시각 (Unix timestamp)
    }

    static targets = ["display"]

    connect() {
        this.updateTimer()
        this.interval = setInterval(() => {
            this.updateTimer()
        }, 1000)
    }

    disconnect() {
        if (this.interval) {
            clearInterval(this.interval)
        }
    }

    updateTimer() {
        const remaining = this.calculateRemaining()

        if (remaining <= 0) {
            this.timeUp()
            return
        }

        this.displayTargets.forEach(target => {
            target.textContent = this.formatTime(remaining)

            // 5분 이하일 때 경고 색상
            if (remaining <= 300) {
                target.classList.add('text-red-500')
            }
        })
    }

    calculateRemaining() {
        const now = Math.floor(Date.now() / 1000)
        const elapsed = now - this.startedAtValue
        return this.timeLimitValue - elapsed
    }

    formatTime(seconds) {
        const mins = Math.floor(seconds / 60)
        const secs = seconds % 60
        return `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`
    }

    timeUp() {
        clearInterval(this.interval)

        if (confirm('시험 시간이 종료되었습니다. 자동으로 제출됩니다.')) {
            // 최종 제출 폼 찾아서 제출
            const submitForm = document.querySelector('form[action*="submit"]')
            if (submitForm) {
                submitForm.requestSubmit()
            } else {
                // 폼이 없으면 페이지 이동
                window.location.href = window.location.pathname.replace('/take', '/submit')
            }
        }
    }
}
