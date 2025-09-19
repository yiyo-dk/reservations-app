// Script para alternar entre formularios de registro y de inicio de sesión
document.addEventListener("DOMContentLoaded", () => {
  const showRegisterForm = document.getElementById("showRegisterForm");
  const loginForm = document.getElementById("loginForm");
  const registerForm = document.getElementById("registerForm");

  showRegisterForm.addEventListener("click", (e) => {
    e.preventDefault();
    loginForm.style.display = "none";
    registerForm.style.display = "block";
  });

  const showLoginForm = document.getElementById("showLoginForm");
  if (showLoginForm) {
    showLoginForm.addEventListener("click", (e) => {
      e.preventDefault();
      registerForm.style.display = "none";
      loginForm.style.display = "block";
    });
  }
});