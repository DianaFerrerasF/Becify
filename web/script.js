/**
 * BECIFY — Sitio Oficial (https://becify.app)
 * Control de tema Claro / Oscuro (Carbón neutro) e inyección segura del correo oficial.
 */

// ÚNICA CONSTANTE DE CORREO OFICIAL
const CORREO_CONTACTO = "becifyapp@gmail.com";
const THEME_STORAGE_KEY = "becify_theme";

document.addEventListener("DOMContentLoaded", () => {
  initThemeToggle();
  injectContactLinks();
});

function initThemeToggle() {
  const toggleBtn = document.getElementById("theme-toggle");
  let savedTheme = null;

  try {
    savedTheme = localStorage.getItem(THEME_STORAGE_KEY);
  } catch (_) {
    savedTheme = null;
  }

  const prefersDark =
    window.matchMedia && window.matchMedia("(prefers-color-scheme: dark)").matches;
  const initialTheme = savedTheme || (prefersDark ? "dark" : "light");

  applyTheme(initialTheme);

  if (toggleBtn) {
    toggleBtn.addEventListener("click", () => {
      const current =
        document.documentElement.getAttribute("data-theme") === "dark" ? "dark" : "light";
      const next = current === "dark" ? "light" : "dark";
      applyTheme(next);
      try {
        localStorage.setItem(THEME_STORAGE_KEY, next);
      } catch (_) {
        // Ignorar en navegación privada si localStorage está restringido
      }
    });
  }
}

function applyTheme(theme) {
  const isDark = theme === "dark";
  document.documentElement.setAttribute("data-theme", isDark ? "dark" : "light");

  const toggleBtn = document.getElementById("theme-toggle");
  const themeIcon = document.getElementById("theme-icon");
  const themeText = document.getElementById("theme-text");

  if (toggleBtn && themeIcon && themeText) {
    toggleBtn.setAttribute("aria-pressed", String(isDark));
    toggleBtn.setAttribute(
      "aria-label",
      isDark ? "Cambiar a modo claro" : "Cambiar a modo oscuro"
    );
    themeIcon.innerHTML = isDark ? "&#9728;" : "&#9790;";
    themeText.textContent = isDark ? "Claro" : "Oscuro";
  }
}

/**
 * Construye dinámicamente los enlaces mailto: en todos los contenedores marcados
 * con [data-email-slot] para no exponer el correo en el HTML estático ante bots.
 */
function injectContactLinks() {
  const slots = document.querySelectorAll("[data-email-slot]");
  slots.forEach((slot) => {
    const link = document.createElement("a");
    link.href = `mailto:${CORREO_CONTACTO}`;
    link.textContent = CORREO_CONTACTO;
    if (slot.hasAttribute("data-pill-style")) {
      link.className = "contact-pill";
    }
    slot.replaceWith(link);
  });
}
