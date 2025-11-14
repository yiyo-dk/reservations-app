// Script de control de modal para hosts
document.addEventListener("turbo:load", () => {
  const openHostModalBtn = document.getElementById('openHostModalBtn');
  const closeHostModalBtn = document.getElementById('closeHostModalBtn');
  const hostModal = document.getElementById('hostModal');
  const hostLoginForm = document.getElementById('hostLoginForm');
  const hostRegisterForm = document.getElementById('hostRegisterForm');

  if (!hostModal) return;

  // Abrir modal con botón
  if (openHostModalBtn) {
    openHostModalBtn.addEventListener('click', (e) => {
      e.stopPropagation();
      hostModal.classList.add('show');
      // Mostrar login por defecto
      if (hostLoginForm) hostLoginForm.style.display = 'block';
      if (hostRegisterForm) hostRegisterForm.style.display = 'none';
    });
  }

  // Cerrar modal con botón X
  if (closeHostModalBtn) {
    closeHostModalBtn.addEventListener('click', () => {
      hostModal.classList.remove('show');
    });
  }

  // Cerrar modal al hacer click fuera
  hostModal.addEventListener('click', (e) => {
    if (e.target === hostModal) {
      hostModal.classList.remove('show');
    }
  });

  // Verificar parámetros URL para abrir modal automáticamente
  const urlParams = new URLSearchParams(window.location.search);
  
  if (urlParams.get('open_host_login') === 'true') {
    hostModal.classList.add('show');
    if (hostLoginForm) hostLoginForm.style.display = 'block';
    if (hostRegisterForm) hostRegisterForm.style.display = 'none';
    // Limpiar parámetro de URL
    window.history.replaceState({}, document.title, window.location.pathname);
  }
  
  if (urlParams.get('open_host_register') === 'true') {
    hostModal.classList.add('show');
    if (hostLoginForm) hostLoginForm.style.display = 'none';
    if (hostRegisterForm) hostRegisterForm.style.display = 'block';
    // Limpiar parámetro de URL
    window.history.replaceState({}, document.title, window.location.pathname);
  }

  // Abrir modal automáticamente si hay errores de registro (desde flash)
  const hostRegisterErrors = hostRegisterForm ? hostRegisterForm.querySelector('.registration-errors') : null;
  if (hostRegisterErrors && hostModal && hostRegisterForm) {
    hostModal.classList.add('show');
    if (hostLoginForm) hostLoginForm.style.display = 'none';
    hostRegisterForm.style.display = 'block';
  }

  // Abrir modal automáticamente si hay errores de login (desde flash específico de host)
  const hostLoginError = hostLoginForm ? hostLoginForm.querySelector('.host-login-error-flash') : null;
  if (hostLoginError && hostModal && hostLoginForm) {
    hostModal.classList.add('show');
    hostLoginForm.style.display = 'block';
    if (hostRegisterForm) hostRegisterForm.style.display = 'none';
  }
});




