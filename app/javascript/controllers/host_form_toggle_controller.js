// Script para alternar entre formularios de registro y login de host
document.addEventListener("turbo:load", () => {
  const showHostRegisterForm = document.getElementById("showHostRegisterForm");
  const showHostLoginForm = document.getElementById("showHostLoginForm");
  const hostLoginForm = document.getElementById("hostLoginForm");
  const hostRegisterForm = document.getElementById("hostRegisterForm");

  if (!hostLoginForm || !hostRegisterForm) return;

  // Mostrar formulario de registro
  if (showHostRegisterForm) {
    showHostRegisterForm.addEventListener("click", (e) => {
      e.preventDefault();
      hostLoginForm.style.display = "none";
      hostRegisterForm.style.display = "block";
    });
  }

  // Mostrar formulario de login
  if (showHostLoginForm) {
    showHostLoginForm.addEventListener("click", (e) => {
      e.preventDefault();
      hostRegisterForm.style.display = "none";
      hostLoginForm.style.display = "block";
    });
  }
});
