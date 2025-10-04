// Script de control de modal de carrito de compras(elemento emergente)
function setupCartModal() {
  document.addEventListener("click", (e) => {
    const openCartBtn = e.target.closest("#openCartBtn");
    if (!openCartBtn) return;

    const modal = document.getElementById("cartModal");
    if (!modal) return;

    e.stopPropagation();
    modal.classList.toggle("show");
  });
}

document.addEventListener("turbo:load", setupCartModal);
document.addEventListener("turbo:frame-load", setupCartModal);
