import { api, saveSession } from '../api-service.js';
import { go } from '../navigation.js';
import { h, field, heading, bindForm, submitButton, link, button } from '../ui-components.js';

export function render(root, mode) {
  const register = mode === 'register';
  const password = field('Şifre','password',{ type: 'password', required: true, minlength: register ? 8 : undefined, maxlength: 72, autocomplete: register ? 'new-password' : 'current-password' });
  const passwordInput = password.querySelector('input');
  const toggle = button('Şifreyi göster', () => {
    const show = passwordInput.type === 'password'; passwordInput.type = show ? 'text' : 'password';
    toggle.textContent = show ? 'Şifreyi gizle' : 'Şifreyi göster';
  }, 'pw-toggle');
  const form = h('form', { class: 'panel form-stack' },
    register && field('Kullanıcı adı','username',{ required: true, minlength: 3, maxlength: 30, autocomplete: 'username', hint: 'Harf, rakam, nokta ve alt çizgi kullanın.' }),
    field('E-posta','email',{ type: 'email', required: true, autocomplete: 'email' }),
    password, toggle,
    register && h('p', {}, 'Şifre en az 8 karakter, bir harf ve bir rakam içermeli.'),
    h('div', { class: 'form-message' }), submitButton(register ? 'Hesap oluştur' : 'Giriş yap'),
    h('div', { class: 'actions' }, register ? 'Hesabın var mı?' : 'Yeni misin?', link(register ? 'login' : 'register', register ? 'Giriş yap' : 'Kayıt ol', 'text-link')));
  root.replaceChildren(h('div', { class: 'form-panel' }, heading(register ? 'Hesap oluştur' : 'Giriş yap',
    'Favorilerin, tercihlerin ve öğün kayıtların hesabında saklanır.'), form));
  bindForm(form, async data => {
    const result = await api('/auth/' + (register ? 'register' : 'login'), { method: 'POST', body: data });
    saveSession(result.data); go(register ? 'profile' : 'home');
  });
}

