import { Controller } from "@hotwired/stimulus"

// 진행률 컨트롤러
export default class extends Controller {
    static values = {
        total: Number,
        current: Number
    }

    static targets = ["bar", "current", "total"]

    connect() {
        this.updateProgress()

        // 자동 저장 이벤트 리스너
        document.addEventListener('autosave:saved', (event) => {
            this.updateFromEvent(event)
        })
    }

    updateProgress() {
        const percentage = (this.currentValue / this.totalValue) * 100

        if (this.hasBarTarget) {
            this.barTarget.style.width = `${percentage}%`
        }

        if (this.hasCurrentTarget) {
            this.currentTargets.forEach(target => {
                target.textContent = this.currentValue
            })
        }

        if (this.hasTotalTarget) {
            this.totalTargets.forEach(target => {
                target.textContent = this.totalValue
            })
        }
    }

    updateFromEvent(event) {
        const { answeredCount, totalCount } = event.detail

        if (answeredCount && totalCount) {
            const percentage = (answeredCount / totalCount) * 100

            if (this.hasBarTarget) {
                this.barTarget.style.width = `${percentage}%`
            }
        }
    }

    next(event) {
        this.currentValue = Math.min(this.currentValue + 1, this.totalValue)
        this.updateProgress()
    }

    previous(event) {
        this.currentValue = Math.max(this.currentValue - 1, 1)
        this.updateProgress()
    }
}
