const form = document.querySelector('#contacto');
const status = document.querySelector('#estado');
const textFields = form.querySelectorAll('[minlength]');

form.querySelector('button').disabled = false;

for (const field of textFields) {
  field.addEventListener('input', () => {
    field.setCustomValidity(
      field.value && field.value.trim().length < field.minLength
        ? `Escribe al menos ${field.minLength} caracteres, sin contar los espacios al principio o al final.`
        : ''
    );
  });
}

form.addEventListener('input', () => {
  status.textContent = '';
});

form.addEventListener('submit', (event) => {
  event.preventDefault();
  status.textContent = 'Consulta validada. Este formulario de demostración no envía mensajes.';
});
