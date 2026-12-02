/**
 * BECIFY — Aplica el tema guardado antes de pintar la página.
 * Se carga de forma síncrona en <head> para evitar el destello del tema claro
 * en quienes prefieren el modo oscuro. El botón de tema se gestiona en script.js.
 */
(function () {
  var theme = null;
  try {
    theme = localStorage.getItem("becify_theme");
  } catch (e) {
    theme = null; // localStorage puede estar bloqueado en navegación privada
  }
  if (theme !== "dark" && theme !== "light") {
    theme =
      window.matchMedia && window.matchMedia("(prefers-color-scheme: dark)").matches
        ? "dark"
        : "light";
  }
  document.documentElement.setAttribute("data-theme", theme);
})();
