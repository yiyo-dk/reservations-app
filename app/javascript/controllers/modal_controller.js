// Script de control de modal (elemento emergente)
document.addEventListener("turbo:load", () => {
  const openModalBtn = document.getElementById('openModalBtn');
  const closeModalBtn = document.getElementById('closeModalBtn');
  const modal = document.getElementById('myModal');

  openModalBtn.addEventListener('click', (e) => {
    e.stopPropagation();
    modal.classList.add('show');
  });

  closeModalBtn.addEventListener('click', () => {
    modal.classList.remove('show');
  });

  modal.addEventListener('click', (e) =>{
    if (e.target === modal){
      modal.classList.remove('show');
    }
  });
});