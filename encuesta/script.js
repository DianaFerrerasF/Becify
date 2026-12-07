/**
 * BECIFY — Lógica de la encuesta de requerimientos (Estudiantes e Instituciones)
 * HTML, CSS y JS puros, sin frameworks ni rastreadores.
 */

// ÚNICA CONSTANTE DE CORREO DE CONTACTO (no repetir en el HTML)
const CORREO_CONTACTO = "becifyapp@gmail.com";
const THEME_STORAGE_KEY = "becify_theme";

document.addEventListener("DOMContentLoaded", () => {
  initThemeToggle();
  initThanksPageContact();
  initSurveyPage();
});

/**
 * Inicializa y alterna entre Light Mode y Dark Mode (Carbón neutro),
 * cambiando también entre logo.png y la variante negativa aprobada logo-dark.png.
 */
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
      const current = document.documentElement.getAttribute("data-theme") === "dark" ? "dark" : "light";
      const next = current === "dark" ? "light" : "dark";
      applyTheme(next);
      try {
        localStorage.setItem(THEME_STORAGE_KEY, next);
      } catch (_) {
        // Ignorar si el navegador bloquea localStorage en modo privado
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
 * Construye un elemento <a> con enlace mailto: usando JavaScript
 * para evitar exponer el correo en el HTML estático ante bots de spam.
 */
function crearEnlaceCorreo() {
  const link = document.createElement("a");
  const protocolo = "mailto:";
  link.href = `${protocolo}${CORREO_CONTACTO}`;
  link.textContent = CORREO_CONTACTO;
  return link;
}

/**
 * Si estamos en gracias.html o en el formulario de instituciones,
 * inyecta la línea de contacto institucional usando la única constante CORREO_CONTACTO.
 */
function initThanksPageContact() {
  const thanksContactBox = document.getElementById("thanks-contact-line");
  if (thanksContactBox) {
    thanksContactBox.textContent =
      "Si representa a una institución y eligió conversar con nosotros: Gracias. Escríbanos a ";
    thanksContactBox.appendChild(crearEnlaceCorreo());
    thanksContactBox.appendChild(document.createTextNode(" y coordinamos."));
  }

  const instTopContact = document.getElementById("inst-top-contact");
  if (instTopContact) {
    const iconSpan = document.createElement("span");
    iconSpan.className = "privacy-icon";
    iconSpan.setAttribute("aria-hidden", "true");
    iconSpan.innerHTML = "&#9993;";

    const textSpan = document.createElement("span");
    textSpan.appendChild(
      document.createTextNode(
        "¿Desea verificar la autenticidad de esta encuesta o prefiere contactarnos directamente antes de responder? Escríbanos a "
      )
    );
    textSpan.appendChild(crearEnlaceCorreo());
    textSpan.appendChild(document.createTextNode(" y con gusto le atenderemos."));

    instTopContact.textContent = "";
    instTopContact.appendChild(iconSpan);
    instTopContact.appendChild(textSpan);
  }
}

/**
 * Inicializa el selector de rol, barra de progreso y validaciones en index.html.
 */
function initSurveyPage() {
  const roleRadios = document.querySelectorAll('input[name="selector_rol"]');
  const formEstudiantes = document.getElementById("form-estudiantes");
  const formInstituciones = document.getElementById("form-instituciones");
  const progressWrapper = document.getElementById("progress-wrapper");

  if (!formEstudiantes || !formInstituciones) return;

  const forms = {
    estudiantes: formEstudiantes,
    instituciones: formInstituciones,
  };

  let activeForm = null;

  // 1. Cambio entre formulario de Estudiante e Institución
  roleRadios.forEach((radio) => {
    radio.addEventListener("change", () => {
      const selectedRole = radio.value;
      activeForm = forms[selectedRole] || null;

      Object.entries(forms).forEach(([key, formEl]) => {
        if (key === selectedRole) {
          formEl.removeAttribute("hidden");
        } else {
          formEl.setAttribute("hidden", "");
        }
      });

      if (activeForm && progressWrapper) {
        progressWrapper.removeAttribute("hidden");
        updateProgress(activeForm);
      }
    });
  });

  // 2. Configurar interactividad y validación en ambos formularios
  Object.values(forms).forEach((formEl) => {
    setupFormInteractions(formEl);
  });
}

/**
 * Configura eventos de cada formulario:
 * - Estilo visual al marcar opciones
 * - Campos condicionales "Otro" / "Otra"
 * - Opciones excluyentes ("Ninguno")
 * - Límite de máximo 2 opciones en la pregunta 4
 * - Mensaje instantáneo con correo en la pregunta 10 de Institución
 * - Validación completa antes de enviar
 */
function setupFormInteractions(formEl) {
  const allInputs = formEl.querySelectorAll('input[type="radio"], input[type="checkbox"], input[type="text"], textarea');

  allInputs.forEach((input) => {
    input.addEventListener("change", (event) => {
      handleInputChange(event.target, formEl);
    });

    if (input.type === "text" || input.tagName === "TEXTAREA") {
      input.addEventListener("input", () => {
        const card = input.closest(".question-card");
        if (card) clearCardError(card);
        updateProgress(formEl);
      });
    }
  });

  formEl.addEventListener("submit", (event) => {
    const isValid = validateForm(formEl);
    if (!isValid) {
      event.preventDefault();
      return;
    }
    // Evita envíos repetidos (doble clic): desactiva el botón mientras se envía
    const submitBtn = formEl.querySelector('button[type="submit"]');
    if (submitBtn) {
      if (submitBtn.disabled) {
        event.preventDefault();
        return;
      }
      submitBtn.disabled = true;
      submitBtn.setAttribute("aria-busy", "true");
      submitBtn.textContent = "Enviando…";
    }
  });
}

/**
 * Maneja cambios en radios y checkboxes dentro de una tarjeta de pregunta.
 */
function handleInputChange(input, formEl) {
  const card = input.closest(".question-card");
  if (!card) return;

  // A. Manejar opciones excluyentes ("Ninguno" / "Ninguna dificultad") primero
  if (input.type === "checkbox") {
    const isExclusive = input.getAttribute("data-exclusive-option") === "true";
    const allCheckboxes = card.querySelectorAll('input[type="checkbox"]');
    const warningBox = card.querySelector(".max-limit-feedback");

    if (isExclusive && input.checked) {
      allCheckboxes.forEach((cb) => {
        if (cb !== input) {
          cb.checked = false;
          toggleOtherInput(cb, false);
        }
      });
      if (warningBox) {
        warningBox.setAttribute("hidden", "");
        warningBox.textContent = "";
      }
    } else if (!isExclusive && input.checked) {
      allCheckboxes.forEach((cb) => {
        if (cb.getAttribute("data-exclusive-option") === "true") {
          cb.checked = false;
        }
      });
    }
  }

  // B. Validar límite máximo de opciones (ej. máximo 2 en pregunta 4)
  const maxChoices = parseInt(card.getAttribute("data-max-choices"), 10);
  if (input.type === "checkbox" && !Number.isNaN(maxChoices)) {
    const checkedBoxes = card.querySelectorAll('input[type="checkbox"]:checked');
    const warningBox = card.querySelector(".max-limit-feedback");

    if (checkedBoxes.length > maxChoices) {
      // Revertimos la tercera selección y mostramos un aviso claro
      input.checked = false;
      if (input.hasAttribute("data-other-trigger")) {
        toggleOtherInput(input, false);
      }
      if (warningBox) {
        warningBox.textContent = `Puedes elegir como máximo ${maxChoices} opciones en esta pregunta. Desmarca una si deseas cambiarla.`;
        warningBox.removeAttribute("hidden");
      }
      updateOptionHighlight(card);
      return;
    } else if (warningBox) {
      warningBox.setAttribute("hidden", "");
      warningBox.textContent = "";
    }
  }

  // C. Mostrar u ocultar el campo de detalle cuando se marca "Otro" / "Otra"
  if (input.hasAttribute("data-other-trigger")) {
    toggleOtherInput(input, input.checked, true);
  }
  if (input.hasAttribute("data-other-clear") && input.checked) {
    const wrapId = input.getAttribute("data-other-clear");
    hideAndClearOtherWrap(wrapId);
  }

  // D. Pregunta 10 de Institución: mostrar mensaje con correo al instante si elige "Sí"
  if (input.hasAttribute("data-interview-yes")) {
    const feedbackEl = document.getElementById("inst-interview-feedback");
    if (feedbackEl) {
      if (input.getAttribute("data-interview-yes") === "true" && input.checked) {
        feedbackEl.textContent = "Gracias. Escríbanos a ";
        feedbackEl.appendChild(crearEnlaceCorreo());
        feedbackEl.appendChild(document.createTextNode(" y coordinamos."));
        feedbackEl.removeAttribute("hidden");
      } else if (input.checked) {
        feedbackEl.setAttribute("hidden", "");
        feedbackEl.textContent = "";
      }
    }
  }

  // E. Actualizar resaltado visual, limpiar error de la tarjeta y recalcular progreso
  updateOptionHighlight(card);
  clearCardError(card);
  updateProgress(formEl);
}

/**
 * Muestra u oculta el contenedor del campo "Otro" / "Otra".
 */
function toggleOtherInput(triggerInput, shouldShow, shouldFocus = false) {
  const wrapId = triggerInput.getAttribute("data-other-trigger");
  if (!wrapId) return;
  const isOptional = triggerInput.getAttribute("data-other-optional") === "true";

  if (shouldShow) {
    const wrap = document.getElementById(wrapId);
    if (!wrap) return;
    wrap.removeAttribute("hidden");
    const textInput = wrap.querySelector("input");
    if (textInput) {
      textInput.required = !isOptional;
      if (shouldFocus) textInput.focus();
    }
  } else {
    hideAndClearOtherWrap(wrapId);
  }
}

function hideAndClearOtherWrap(wrapId) {
  const wrap = document.getElementById(wrapId);
  if (!wrap) return;
  wrap.setAttribute("hidden", "");
  const textInput = wrap.querySelector("input");
  if (textInput) {
    textInput.required = false;
    textInput.value = "";
  }
}

/**
 * Resalta con la clase .is-checked las etiquetas de opciones seleccionadas.
 */
function updateOptionHighlight(card) {
  const labels = card.querySelectorAll(".option-label");
  labels.forEach((label) => {
    const ctrl = label.querySelector('input[type="radio"], input[type="checkbox"]');
    if (ctrl && ctrl.checked) {
      label.classList.add("is-checked");
    } else {
      label.classList.remove("is-checked");
    }
  });
}

/**
 * Verifica si una tarjeta de pregunta obligatoria ya está respondida completa.
 */
function isCardCompleted(card) {
  const type = card.getAttribute("data-question-type");

  if (type === "radio") {
    const checked = card.querySelector('input[type="radio"]:checked');
    if (!checked) return false;
    if (
      checked.hasAttribute("data-other-trigger") &&
      checked.getAttribute("data-other-optional") !== "true"
    ) {
      const wrap = document.getElementById(checked.getAttribute("data-other-trigger"));
      const txt = wrap ? wrap.querySelector("input") : null;
      if (txt && txt.value.trim() === "") return false;
    }
    return true;
  }

  if (type === "checkbox") {
    const checkedList = card.querySelectorAll('input[type="checkbox"]:checked');
    if (checkedList.length === 0) return false;
    for (const cb of checkedList) {
      if (
        cb.hasAttribute("data-other-trigger") &&
        cb.getAttribute("data-other-optional") !== "true"
      ) {
        const wrap = document.getElementById(cb.getAttribute("data-other-trigger"));
        const txt = wrap ? wrap.querySelector("input") : null;
        if (txt && txt.value.trim() === "") return false;
      }
    }
    return true;
  }

  if (type === "matrix") {
    const rows = card.querySelectorAll("[data-matrix-row]");
    for (const row of rows) {
      if (!row.querySelector('input[type="radio"]:checked')) {
        return false;
      }
    }
    return rows.length > 0;
  }

  return true;
}

/**
 * Calcula y actualiza la barra de progreso superior sobre las 9 preguntas cerradas obligatorias.
 */
function updateProgress(formEl) {
  const requiredCards = formEl.querySelectorAll(
    '.question-card[data-question-type="radio"], .question-card[data-question-type="checkbox"], .question-card[data-question-type="matrix"]'
  );
  const total = requiredCards.length;
  let completed = 0;

  requiredCards.forEach((card) => {
    if (isCardCompleted(card)) {
      completed += 1;
    }
  });

  const percent = total > 0 ? Math.round((completed / total) * 100) : 0;
  const progressBar = document.getElementById("progress-bar");
  const progressFill = document.getElementById("progress-fill");
  const progressLabel = document.getElementById("progress-label");

  if (progressBar && progressFill && progressLabel) {
    progressBar.setAttribute("aria-valuemax", String(total));
    progressBar.setAttribute("aria-valuenow", String(completed));
    progressFill.style.width = `${percent}%`;
    progressLabel.textContent = `Obligatorias: ${completed} de ${total} (${percent}%)`;
  }
}

/**
 * Valida todas las preguntas cerradas obligatorias antes de permitir el envío a Netlify.
 */
function validateForm(formEl) {
  const cards = formEl.querySelectorAll(".question-card");
  let firstInvalidCard = null;

  cards.forEach((card) => {
    clearCardError(card);
    const type = card.getAttribute("data-question-type");

    if (type === "optional-text") return;

    if (type === "radio") {
      const checked = card.querySelector('input[type="radio"]:checked');
      if (!checked) {
        showCardError(card, "Por favor, selecciona una opción para continuar.");
        if (!firstInvalidCard) firstInvalidCard = card;
        return;
      }
      if (
        checked.hasAttribute("data-other-trigger") &&
        checked.getAttribute("data-other-optional") !== "true"
      ) {
        const wrap = document.getElementById(checked.getAttribute("data-other-trigger"));
        const txt = wrap ? wrap.querySelector("input") : null;
        if (txt && txt.value.trim() === "") {
          showCardError(card, "Por favor, escribe el detalle en el campo \"Otro / Otra\".");
          if (!firstInvalidCard) firstInvalidCard = card;
        }
      }
    } else if (type === "checkbox") {
      const checkedList = card.querySelectorAll('input[type="checkbox"]:checked');
      const maxChoices = parseInt(card.getAttribute("data-max-choices"), 10);

      if (checkedList.length === 0) {
        showCardError(card, "Por favor, selecciona al menos una opción.");
        if (!firstInvalidCard) firstInvalidCard = card;
        return;
      }

      if (!Number.isNaN(maxChoices) && checkedList.length > maxChoices) {
        showCardError(card, `Por favor, selecciona como máximo ${maxChoices} opciones.`);
        if (!firstInvalidCard) firstInvalidCard = card;
        return;
      }

      for (const cb of checkedList) {
        if (cb.hasAttribute("data-other-trigger")) {
          const wrap = document.getElementById(cb.getAttribute("data-other-trigger"));
          const txt = wrap ? wrap.querySelector("input") : null;
          if (txt && txt.value.trim() === "") {
            showCardError(card, "Por favor, especifica el detalle para la opción \"Otro\".");
            if (!firstInvalidCard) firstInvalidCard = card;
            break;
          }
        }
      }
    } else if (type === "matrix") {
      const rows = card.querySelectorAll("[data-matrix-row]");
      let allAnswered = true;
      rows.forEach((row) => {
        if (!row.querySelector('input[type="radio"]:checked')) {
          allAnswered = false;
        }
      });
      if (!allAnswered) {
        showCardError(card, "Por favor, selecciona un valor del 1 al 5 en cada una de las filas.");
        if (!firstInvalidCard) firstInvalidCard = card;
      }
    }
  });

  if (firstInvalidCard) {
    firstInvalidCard.scrollIntoView({ behavior: "smooth", block: "center" });
    const firstInput = firstInvalidCard.querySelector(
      'input:not([type="hidden"]):not([disabled])'
    );
    if (firstInput) {
      firstInput.focus({ preventScroll: true });
    }
    return false;
  }

  return true;
}

function showCardError(card, message) {
  card.classList.add("has-error");
  const errBox = card.querySelector(".question-error");
  if (errBox) {
    errBox.textContent = message;
    errBox.removeAttribute("hidden");
  }
}

function clearCardError(card) {
  card.classList.remove("has-error");
  const errBox = card.querySelector(".question-error");
  if (errBox) {
    errBox.textContent = "";
    errBox.setAttribute("hidden", "");
  }
}
