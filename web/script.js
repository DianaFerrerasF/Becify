/**
 * BECIFY — Sitio Oficial (https://becify.app)
 * Control de tema Claro / Oscuro (Carbón neutro) e inyección segura del correo oficial.
 */

// ÚNICA CONSTANTE DE CORREO OFICIAL
const CORREO_CONTACTO = "becifyapp@gmail.com";
const THEME_STORAGE_KEY = "becify_theme";

const prefersReducedMotion =
  window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches;

document.addEventListener("DOMContentLoaded", () => {
  initThemeToggle();
  injectContactLinks();
  initRevealOnScroll();
  initScatterParallax();
  initActiveNav();
});

/**
 * Añade .is-visible a los elementos marcados cuando entran en pantalla.
 * Sin IntersectionObserver o con movimiento reducido, se muestran de inmediato.
 */
function initRevealOnScroll() {
  const targets = document.querySelectorAll("[data-reveal], [data-observe]");
  if (!targets.length) return;

  if (prefersReducedMotion || !("IntersectionObserver" in window)) {
    targets.forEach((el) => el.classList.add("is-visible"));
    return;
  }

  const observer = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add("is-visible");
          observer.unobserve(entry.target); // Se anima una sola vez
        }
      });
    },
    { threshold: 0.25 }
  );
  targets.forEach((el) => observer.observe(el));
}

/**
 * Los recortes del hero se desplazan levemente con el puntero, cada uno a
 * distinta profundidad. Solo en dispositivos con puntero fino (no táctiles).
 */
function initScatterParallax() {
  const board = document.querySelector(".scatter-board");
  const finePointer = window.matchMedia && window.matchMedia("(pointer: fine)").matches;
  if (!board || prefersReducedMotion || !finePointer) return;

  const clips = Array.from(board.querySelectorAll(".clip"));
  const depths = [14, -10, 6, -14, 10]; // píxeles máximos por recorte
  let frame = null;

  board.addEventListener("pointermove", (event) => {
    const rect = board.getBoundingClientRect();
    const x = (event.clientX - rect.left) / rect.width - 0.5; // de -0.5 a 0.5
    const y = (event.clientY - rect.top) / rect.height - 0.5;
    if (frame) cancelAnimationFrame(frame);
    frame = requestAnimationFrame(() => {
      clips.forEach((clip, i) => {
        const depth = depths[i % depths.length];
        clip.style.setProperty("--tx", `${(x * depth).toFixed(1)}px`);
        clip.style.setProperty("--ty", `${(y * depth).toFixed(1)}px`);
      });
    });
  });

  board.addEventListener("pointerleave", () => {
    clips.forEach((clip) => {
      clip.style.setProperty("--tx", "0px");
      clip.style.setProperty("--ty", "0px");
    });
  });
}

/**
 * Resalta en la navegación la sección que se está leyendo.
 */
function initActiveNav() {
  const links = Array.from(document.querySelectorAll('.header-nav a[href^="#"]'));
  if (!links.length || !("IntersectionObserver" in window)) return;

  const byId = new Map(links.map((link) => [link.getAttribute("href").slice(1), link]));
  const sections = Array.from(byId.keys())
    .map((id) => document.getElementById(id))
    .filter(Boolean);

  const observer = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (!entry.isIntersecting) return;
        links.forEach((link) => {
          link.classList.remove("is-active");
          link.removeAttribute("aria-current");
        });
        const active = byId.get(entry.target.id);
        if (active) {
          active.classList.add("is-active");
          active.setAttribute("aria-current", "true");
        }
      });
    },
    { rootMargin: "-45% 0px -50% 0px" } // la sección que cruza el centro de la pantalla
  );
  sections.forEach((section) => observer.observe(section));
}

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
