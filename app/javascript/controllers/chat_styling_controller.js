import { Controller } from "@hotwired/stimulus"

// Se conecta al div de mensajes (el <div> de show.html.erb)
export default class extends Controller {
  // Obtenemos los valores del usuario actual desde los data-attributes
  static values = {
    currentSenderId: Number,
    currentSenderType: String
  }

  connect() {
    // Estiliza todos los mensajes al cargar la página
    this.styleMessages()
  }

  // Esta función es llamada por 'data-action' cada vez
  // que Turbo Stream agrega un nuevo mensaje (propio o ajeno)
  styleMessages() {
    // Buscamos todos los mensajes dentro del div
    const messages = this.element.querySelectorAll(".message")

    messages.forEach(messageEl => {
      // Obtenemos los datos del remitente del mensaje (del _message.html.erb)
      const senderId = Number(messageEl.dataset.senderId)
      const senderType = messageEl.dataset.senderType

      // Comparamos: ¿El remitente del mensaje es el usuario actual?
      if (senderId === this.currentSenderIdValue && senderType === this.currentSenderTypeValue) {
        // ES ENVIADO (por mí)
        messageEl.classList.add("message-sent")
        messageEl.classList.remove("message-received") // Por si acaso
      } else {
        // ES RECIBIDO (por el otro)
        messageEl.classList.add("message-received")
        messageEl.classList.remove("message-sent") // Por si acaso
      }
    })
  }
}