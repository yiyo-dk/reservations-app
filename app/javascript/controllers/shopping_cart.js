// Script de control de modal de carrito de compras(elemento emergente)
document.addEventListener("turbo:load", () => {
  const openShopBtn = document.getElementById('openShopBtn');
  const modal = document.getElementById('cartModal');

  openShopBtn.addEventListener('click', (e) => {
    e.stopPropagation();
    modal.classList.toggle('show'); 
  });
});