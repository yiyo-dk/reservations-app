import { Controller } from "@hotwired/stimulus"

// Se conecta al div de mensajes (el <div> de show.html.erb)
export default class extends Controller {
  // Obtenemos los valores del usuario actual desde los data-attributes
  static values = {
    currentSenderId: Number,
    currentSenderType: String
  }

  connect() {
    console.log("Chat Styling Connected!")
    console.log("Current Sender ID:", this.currentSenderIdValue)
    console.log("Current Sender Type:", this.currentSenderTypeValue)
    
    // Estiliza todos los mensajes al cargar la página
    this.styleMessages()
    
    // Observador para detectar cuando se agregan nuevos mensajes
    this.setupObserver()
  }

  disconnect() {
    // Limpiamos el observador cuando se desconecta
    if (this.observer) {
      this.observer.disconnect()
    }
  }

  // Configurar MutationObserver para detectar cambios en el DOM
  setupObserver() {
    this.observer = new MutationObserver((mutations) => {
      // Solo ejecutamos si se agregaron nodos
      let shouldStyle = false
      mutations.forEach(mutation => {
        if (mutation.addedNodes.length > 0) {
          mutation.addedNodes.forEach(node => {
            if (node.classList && node.classList.contains('message-bubble')) {
              shouldStyle = true
            }
          })
        }
      })
      
      if (shouldStyle) {
        console.log("New message detected via MutationObserver")
        this.styleMessages()
      }
    })

    // Observar cambios en los hijos directos del contenedor
    this.observer.observe(this.element, {
      childList: true,
      subtree: true
    })
  }

  // Esta función es llamada por 'data-action' cada vez
  // que Turbo Stream agrega un nuevo mensaje (propio o ajeno)
  styleMessages() {
    console.log("Styling messages...")
    
    // Usamos requestAnimationFrame para asegurar que el DOM esté actualizado
    requestAnimationFrame(() => {
      // Buscamos todos los mensajes dentro del div
      const messages = this.element.querySelectorAll(".message-bubble")
      console.log("Found messages:", messages.length)

      messages.forEach(messageEl => {
        // Obtenemos los datos del remitente del mensaje (del _message.html.erb)
        const senderId = Number(messageEl.dataset.senderId)
        const senderType = messageEl.dataset.senderType

        console.log(`Message - Sender ID: ${senderId}, Type: ${senderType}`)
        console.log(`Current - Sender ID: ${this.currentSenderIdValue}, Type: ${this.currentSenderTypeValue}`)

        // Comparamos: ¿El remitente del mensaje es el usuario actual?
        if (senderId === this.currentSenderIdValue && senderType === this.currentSenderTypeValue) {
          // ES ENVIADO (por mí)
          console.log("  -> SENT message")
          messageEl.classList.add("message-sent")
          messageEl.classList.remove("message-received") // Por si acaso
        } else {
          // ES RECIBIDO (por el otro)
          console.log("  -> RECEIVED message")
          messageEl.classList.add("message-received")
          messageEl.classList.remove("message-sent") // Por si acaso
        }
      })
    })
  }
}
