document.addEventListener("turbo:load", () =>{
  document.addEventListener("click", (event) => {
    if (event.target.closest("#closePopupBtn")) {
      const alert = document.getElementById("alertLogin");
      if (alert) {
        alert.classList.add('hide'); 
      }
    }
  });
});