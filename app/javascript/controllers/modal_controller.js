// Script de control de modal (elemento emergente)
document.addEventListener("turbo:load", () => {
  const openModalBtn = document.getElementById('openModalBtn');
  const openModalSmallBtns = document.querySelectorAll('.btn-open-login');
  const closeModalBtn = document.getElementById('closeModalBtn');
  const modal = document.getElementById('myModal');

  if (openModalBtn) {
    openModalBtn.addEventListener('click', (e) => {
      e.stopPropagation();
      modal.classList.add('show');
    });
  }

  if (openModalSmallBtns && openModalSmallBtns.length) {
    openModalSmallBtns.forEach(btn => {
      btn.addEventListener('click', (e) => {
        e.stopPropagation();
        modal.classList.add('show');
      });
    });
  }

  closeModalBtn.addEventListener('click', () => {
    modal.classList.remove('show');
  });

  modal.addEventListener('click', (e) =>{
    if (e.target === modal){
      modal.classList.remove('show');
    }
  });
});