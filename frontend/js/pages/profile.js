import { api, clearSession, session } from '../api-service.js';
import { h, field, heading, loading, requireLogin, bindForm, submitButton, link, button, notice, splitList } from '../ui-components.js';
import { errorState } from '../error-handler.js';
import { go } from '../navigation.js';

const diets = [['hepsi','Tümü'],['etli','Etli'],['vejetaryen','Vejetaryen'],['vegan','Vegan'],['pesketaryen','Pesketaryen']];
const allergens = [['gluten','Gluten'],['sut','Süt'],['yumurta','Yumurta'],['kuruyemis','Kabuklu yemiş'],['susam','Susam'],['deniz_urunu','Deniz ürünü'],['soya','Soya'],['hardal','Hardal']];
const activity = [['','Belirtilmedi'],['sedanter','Hareketsiz'],['hafif','Hafif'],['orta','Orta'],['yuksek','Yüksek'],['cok_yuksek','Çok yüksek']];
export function render(root) {
  if (!requireLogin(root)) return;
  async function load() {
    root.replaceChildren(loading());
    try {
      const { data } = await api('/profile');
      const p = data.preferences;
      const form = h('form', { class: 'panel form-stack' },
        h('h2', {}, 'Beslenme tercihleri'),
        field('Beslenme türü','dietType',{ choices: diets, value: p.dietType }),
        h('fieldset', {}, h('legend', {}, 'Alerjiler'), h('div', { class: 'form-grid' }, allergens.map(([v,label]) =>
          h('label', { class: 'check-label' }, h('input', { type: 'checkbox', name: 'allergies', value: v, checked: p.allergies.includes(v) }), label)))),
        field('İstenmeyen malzemeler','dislikedIngredients',{ value: (p.dislikedIngredients || []).join(', '), hint: 'Virgülle ayırın.' }),
        h('h2', {}, 'Profil bilgileri'),
        h('div', { class: 'form-grid' },
          field('Yaş','age',{ type: 'number', min: 13, max: 120, value: p.age ?? '' }),
          field('Boy (cm)','heightCm',{ type: 'number', min: 100, max: 250, value: p.heightCm ?? '' }),
          field('Kilo (kg)','weightKg',{ type: 'number', min: 25, max: 350, step: '0.1', value: p.weightKg ?? '' }),
          field('Cinsiyet','gender',{ choices: [['','Belirtilmedi'],['kadin','Kadın'],['erkek','Erkek']], value: p.gender || '' }),
          field('Aktivite','activityLevel',{ choices: activity, value: p.activityLevel || '' }),
          field('Günlük kalori hedefi','dailyCalorieGoal',{ type: 'number', min: 800, max: 6000, value: p.dailyCalorieGoal ?? '' })),
        p.calculatedNeeds && h('p', {}, 'Hesaplanan günlük ihtiyaç: ' + p.calculatedNeeds.dailyTarget + ' kcal'),
        h('div', { class: 'form-message' }), submitButton('Profili kaydet'));
      const logout = button('Çıkış yap', async () => {
        logout.disabled = true;
        try { await api('/auth/logout', { method: 'POST' }); }
        catch { /* Yerel oturum da kapatılır. */ }
        clearSession(); go('home');
      }, 'btn ghost','logout');
      root.replaceChildren(heading(data.user.username,'Profilini ve önerilerde kullanılacak tercihlerini düzenle.'),
        h('div', { class: 'two-col' }, form,
          h('aside', { class: 'panel stack' }, h('h2', {}, 'Hesap araçları'), h('p', {}, data.user.email),
            link('favorites','Favorilerim','btn secondary',{},'heart'), link('tracker','Kalori takibi','btn secondary',{},'chart'),
            link('history','Öğün geçmişi','btn secondary',{},'clock'), link('market','Market listesi','btn secondary',{},'basket'), logout)));
      bindForm(form, async values => {
        const body = { dietType: values.dietType, allergies: new FormData(form).getAll('allergies'), dislikedIngredients: splitList(values.dislikedIngredients) };
        ['age','heightCm','weightKg','dailyCalorieGoal'].forEach(k => { body[k] = values[k] === '' ? null : Number(values[k]); });
        ['gender','activityLevel'].forEach(k => { body[k] = values[k] || null; });
        const result = await api('/profile', { method: 'PATCH', body });
        notice('Profil güncellendi.');
        if (result.data.preferences.calculatedNeeds) notice('Günlük ihtiyaç: ' + result.data.preferences.calculatedNeeds.dailyTarget + ' kcal');
      });
    } catch (e) { root.replaceChildren(errorState(e, load)); }
  }
  load();
}

