import { Controller } from "@hotwired/stimulus"

// Se conecta al div de mensajes y maneja el scroll
export default class extends Controller {
  
  // Apenas se conecta (al cargar la página), baja el scroll
  connect() {
    // Esperamos un momento para que el DOM se renderice completamente
    setTimeout(() => {
      this.scrollToBottom(false) // Sin animación al cargar
    }, 100)
    
    // Configurar observador para detectar nuevos mensajes
    this.setupObserver()
  }

  disconnect() {
    if (this.observer) {
      this.observer.disconnect()
    }
  }

  // Configurar MutationObserver para detectar cuando se agregan mensajes
  setupObserver() {
    this.observer = new MutationObserver((mutations) => {
      mutations.forEach(mutation => {
        if (mutation.addedNodes.length > 0) {
          mutation.addedNodes.forEach(node => {
            // Si se agregó un mensaje, hacer scroll
            if (node.classList && node.classList.contains('message-bubble')) {
              this.scrollToBottom(true)
            }
          })
        }
      })
    })

    // Observar cambios en los hijos del contenedor
    this.observer.observe(this.element, {
      childList: true,
      subtree: true
    })
  }

  // Esta función es llamada por el 'data-action' en show.html.erb
  // cada vez que Turbo Stream agrega un nuevo mensaje.
  onMessageAdded() {
    this.scrollToBottom(true) // Con animación suave al agregar mensaje
  }

  // La función que hace la magia con scroll suave
  scrollToBottom(smooth = true) {
    // Usamos requestAnimationFrame para asegurar que el DOM se haya actualizado
    requestAnimationFrame(() => {
      requestAnimationFrame(() => {
        // Doble requestAnimationFrame para asegurar que los estilos se aplicaron
        this.element.scrollTo({
          top: this.element.scrollHeight,
          behavior: smooth ? 'smooth' : 'auto'
        })
      })
    })
  }
}