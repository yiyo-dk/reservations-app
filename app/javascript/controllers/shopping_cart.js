// Script de control de modal de carrito de compras(elemento emergente)
document.addEventListener("turbo:load", () => {
  const openCartBtn = document.getElementById('openCartBtn');
  const modal = document.getElementById('cartModal');

  openCartBtn.addEventListener('click', (e) => {
    e.stopPropagation();
    modal.classList.toggle('show'); 
  });
});