// Script de control de modal de carrito de compras(elemento emergente)
document.addEventListener("turbo:load", () => {
  document.addEventListener("click", (e) => {
    const openCartBtn = e.target.closest("#openCartBtn");
    if (!openCartBtn) return;

    const modal = document.getElementById("cartModal");
    if (!modal) return;

    e.stopPropagation();
    modal.classList.toggle("show");
  });
});
