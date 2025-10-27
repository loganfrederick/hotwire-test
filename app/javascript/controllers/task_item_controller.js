import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["toggleButton", "title", "editButton"]

  connect() {
    console.log("Task item controller connected")
  }

  toggleTask(event) {
    // Add visual feedback
    const button = this.toggleButtonTarget
    button.classList.add("animate-pulse")
    
    setTimeout(() => {
      button.classList.remove("animate-pulse")
    }, 150)
  }

  editTask(event) {
    // Add visual feedback for edit action
    const button = this.editButtonTarget
    button.classList.add("animate-bounce")
    
    setTimeout(() => {
      button.classList.remove("animate-bounce")
    }, 300)
    
    // In a real app, you might show an inline edit form here
    console.log("Edit task functionality would be implemented here")
  }

  deleteTask(event) {
    // Add visual feedback before deletion
    this.element.classList.add("animate-pulse", "bg-red-50")
    
    // Add a shake animation
    setTimeout(() => {
      this.element.classList.add("animate-bounce")
    }, 100)
  }
}
