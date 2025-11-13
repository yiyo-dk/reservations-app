import { Controller } from "@hotwired/stimulus"

// Conectado al formulario de mensajes para mejorar la UX
export default class extends Controller {
  static targets = ["input", "submit"]

  // Se ejecuta después de enviar el formulario con Turbo
  resetForm(event) {
    // Solo reseteamos si el envío fue exitoso (status 200)
    if (event.detail.success) {
      // Limpia el textarea
      if (this.hasInputTarget) {
        this.inputTarget.value = ""
        // Resetea la altura del textarea
        this.inputTarget.style.height = "auto"
      }
      
      // Opcional: dar focus al input para seguir escribiendo
      setTimeout(() => {
        if (this.hasInputTarget) {
          this.inputTarget.focus()
        }
      }, 100)
    }
  }

  // Auto-resize del textarea mientras escribes
  resize(event) {
    const textarea = event.target
    textarea.style.height = "auto"
    textarea.style.height = Math.min(textarea.scrollHeight, 120) + "px"
  }
}
