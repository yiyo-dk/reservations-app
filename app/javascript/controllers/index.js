// 1. Importa la instancia de la aplicación Stimulus (de application.js)
import { application } from "./application" 

// 2. Importa el cargador de Stimulus
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading" 

// 3. Carga ansiosa de los controladores
// NOTA: La sintaxis original que enviaste estaba bien, pero si el problema
// es con la importación, esta estructura explícita es más segura.
eagerLoadControllersFrom("controllers", application)
