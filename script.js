const menuButton = document.querySelector('.menu-toggle');
const navigation = document.querySelector('#navigation');

// Keep navigation available without JavaScript; only collapse it after enhancement.
menuButton.hidden = false;
navigation.classList.add('is-closed');
menuButton.addEventListener('click', () => {
  const expanded = menuButton.getAttribute('aria-expanded') === 'true';
  menuButton.setAttribute('aria-expanded', String(!expanded));
  navigation.classList.toggle('is-closed', expanded);
});
navigation.addEventListener('click', (event) => {
  if (event.target.closest('a')) {
    menuButton.setAttribute('aria-expanded', 'false');
    navigation.classList.add('is-closed');
  }
});

const form = document.querySelector('#signup-form');
const email = document.querySelector('#email');
const status = document.querySelector('#form-status');
form.querySelector('button').disabled = false;
form.addEventListener('submit', (event) => {
  event.preventDefault();
  if (!email.validity.valid) {
    email.setAttribute('aria-invalid', 'true');
    status.textContent = 'Veuillez saisir une adresse e-mail valide.';
    email.focus();
    return;
  }
  email.removeAttribute('aria-invalid');
  status.textContent = 'Le format de cette adresse est valide. Les inscriptions ne sont pas encore ouvertes : aucune adresse n’a été envoyée ni enregistrée.';
});
