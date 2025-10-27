import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "submit", "error"]

  connect() {
    console.log("Task form controller connected")
    this.validateInput()
  }

  validateInput() {
    const input = this.inputTarget
    const submit = this.submitTarget
    const error = this.errorTarget
    
    // Clear previous errors
    if (error) {
      error.textContent = ""
      error.classList.add("hidden")
    }
    
    // Enable/disable submit button based on input
    if (input.value.trim().length > 0) {
      submit.disabled = false
      submit.classList.remove("opacity-50", "cursor-not-allowed")
      submit.classList.add("hover:bg-blue-700")
    } else {
      submit.disabled = true
      submit.classList.add("opacity-50", "cursor-not-allowed")
      submit.classList.remove("hover:bg-blue-700")
    }
  }

  handleSubmit(event) {
    // Reset form after successful submission
    if (event.detail.success) {
      this.inputTarget.value = ""
      this.validateInput()
      
      // Add a subtle animation to the form
      this.element.classList.add("animate-pulse")
      setTimeout(() => {
        this.element.classList.remove("animate-pulse")
      }, 200)
    }
  }
}
