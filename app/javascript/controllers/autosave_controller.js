import { Controller } from "@hotwired/stimulus"

// 자동 저장 컨트롤러
export default class extends Controller {
    static values = {
        questionId: Number,
        examId: Number
    }

    static targets = ["input", "status"]

    save(event) {
        const answer = event.target.value

        // 저장 상태 표시
        this.showStatus("저장 중...", "text-gray-500")

        // Debounce를 위한 타이머 클리어
        if (this.saveTimeout) {
            clearTimeout(this.saveTimeout)
        }

        // 500ms 후 저장
        this.saveTimeout = setTimeout(() => {
            this.performSave(answer)
        }, 500)
    }

    async performSave(answer) {
        const examId = this.examIdValue || this.element.closest('[data-autosave-exam-id-value]')?.dataset?.autosaveExamIdValue
        const questionId = this.questionIdValue

        if (!examId || !questionId) {
            console.error('Exam ID or Question ID not found')
            return
        }

        const url = `/exams/${examId}/questions/${questionId}/save_answer`

        try {
            const response = await fetch(url, {
                method: 'PATCH',
                headers: {
                    'Content-Type': 'application/json',
                    'X-CSRF-Token': this.csrfToken
                },
                body: JSON.stringify({ answer: answer })
            })

            const data = await response.json()

            if (data.success) {
                this.showStatus("✓ 저장됨", "text-green-600")

                // 진행률 업데이트 이벤트 발생
                this.dispatch("saved", {
                    detail: {
                        answeredCount: data.answered_count,
                        totalCount: data.total_count
                    }
                })
            } else {
                this.showStatus("✗ 저장 실패", "text-red-600")
            }
        } catch (error) {
            console.error('Save error:', error)
            this.showStatus("✗ 저장 실패", "text-red-600")
        }
    }

    showStatus(message, className) {
        if (this.hasStatusTarget) {
            this.statusTargets.forEach(target => {
                target.textContent = message
                target.className = `text-sm ${className}`
            })
        }
    }

    get csrfToken() {
        return document.querySelector('meta[name="csrf-token"]')?.content || ''
    }
}
