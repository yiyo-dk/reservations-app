import { Controller } from "@hotwired/stimulus"

// Se conecta al div de mensajes y maneja el scroll
export default class extends Controller {
  
  // Apenas se conecta (al cargar la página), baja el scroll
  connect() {
    this.scrollToBottom()
  }

  // Esta función es llamada por el 'data-action' en show.html.erb
  // cada vez que Turbo Stream agrega un nuevo mensaje.
  onMessageAdded() {
    this.scrollToBottom()
  }

  // La función que hace la magia
  scrollToBottom() {
    // this.element se refiere al <div> de mensajes
    this.element.scrollTop = this.element.scrollHeight
  }
}