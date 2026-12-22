const { useState } = React;

// Harmanla Özel Marka Logosu (#2: Geometrik H Monogram + Taze Fesleğen Yaprağı)
function BrandLogo({ onClick }) {
  const { name, tagline } = window.BRAND_CONFIG;
  return (
    <div className="brand" onClick={onClick} role="button" tabIndex={0}>
      <div className="brand-mark" aria-hidden="true">
        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round">
          <path d="M5 4v16" />
          <path d="M19 10v10" />
          <path d="M5 12h14" />
          <path d="M14 9c0-3.2 2.4-5 5.5-5 0 3.1-1.8 5.5-5 5.5Z" fill="currentColor" stroke="none" />
        </svg>
      </div>
      <div className="brand-text">
        <span className="brand-name">{name}</span>
        <span className="brand-tag" style={{ textTransform: 'none', letterSpacing: '0.01em', fontSize: '0.72rem' }}>
          {tagline}
        </span>
      </div>
    </div>
  );
}

// Üst Navigasyon
function Navbar({ activePage, setActivePage, favCount, listCount, user, onOpenAuth, onLogout, theme, onToggleTheme }) {
  return (
    <header className="navbar">
      <div className="container navbar-inner">
        <BrandLogo onClick={() => setActivePage('home')} />

        <nav className="nav-links" aria-label="Ana navigasyon">
          <button
            className={`nav-link ${activePage === 'home' ? 'active' : ''}`}
            onClick={() => setActivePage('home')}
          >
            Ana Sayfa
          </button>
          <button
            className={`nav-link ${activePage === 'recipes' ? 'active' : ''}`}
            onClick={() => setActivePage('recipes')}
          >
            Tarifler
          </button>
          <button
            className={`nav-link ${activePage === 'ai' ? 'active' : ''}`}
            onClick={() => setActivePage('ai')}
          >
            AI Şef
          </button>
          <button
            className={`nav-link ${activePage === 'planner' ? 'active' : ''}`}
            onClick={() => setActivePage('planner')}
          >
            Planlayıcı
          </button>
          <button
            className={`nav-link ${activePage === 'shopping' ? 'active' : ''}`}
            onClick={() => setActivePage('shopping')}
          >
            Liste
            {listCount > 0 && <span className="nav-badge">{listCount}</span>}
          </button>
          <button
            className={`nav-link ${activePage === 'favorites' ? 'active' : ''}`}
            onClick={() => setActivePage('favorites')}
          >
            Favoriler
            {favCount > 0 && <span className="nav-badge">{favCount}</span>}
          </button>
        </nav>

        <div className="nav-actions">
          <button
            className="btn btn-secondary btn-sm"
            onClick={onToggleTheme}
            title={theme === 'dark' ? 'Açık moda geç' : 'Koyu moda geç'}
            aria-label={theme === 'dark' ? 'Açık moda geç' : 'Koyu moda geç'}
            style={{ padding: '8px 12px', minWidth: 40 }}
          >
            {theme === 'dark' ? '☀️' : '🌙'}
          </button>
          {user ? (
            <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
              <div className="user-chip">
                <div className="user-avatar">{user.name.charAt(0).toUpperCase()}</div>
                <span>{user.name}</span>
              </div>
              <button className="btn btn-ghost btn-sm" onClick={onLogout}>
                Çıkış
              </button>
            </div>
          ) : (
            <button className="btn btn-primary btn-sm" onClick={onOpenAuth}>
              Giriş Yap
            </button>
          )}
        </div>
      </div>
    </header>
  );
}

function getCategoryIconSvg(category) {
  const c = (category || '').toLowerCase();
  const base = { width: 28, height: 28, viewBox: '0 0 24 24', fill: 'none', stroke: 'currentColor', strokeWidth: 1.6, strokeLinecap: 'round', strokeLinejoin: 'round' };
  if (c.includes('tatlı') || c.includes('tatli')) {
    return (
      <svg {...base}>
        <path d="M20 21v-8a2 2 0 0 0-2-2H6a2 2 0 0 0-2 2v8" />
        <path d="M4 16s.5-1 2-1 2.5 2 4 2 2.5-2 4-2 2.5 2 4 2 2-1 2-1" />
        <path d="M2 21h20" />
        <path d="M12 7v4" />
        <path d="M12 3h.01" />
      </svg>
    );
  }
  if (c.includes('salata')) {
    return (
      <svg {...base}>
        <path d="M11 20A7 7 0 0 1 9.8 6.1C15.5 5 17 4.48 19 2c1 2 2 4.18 2 8 0 5.5-4.78 10-10 10Z" />
        <path d="M2 21c0-3 1.85-5.36 5.08-6C9.5 14.52 12 13 13 12" />
      </svg>
    );
  }
  if (c.includes('çorba') || c.includes('corba')) {
    return (
      <svg {...base}>
        <path d="M4 12h16a8 8 0 0 1-16 0Z" />
        <path d="M9 19h6" />
        <path d="M9 4v3" />
        <path d="M12 3v4" />
        <path d="M15 4v3" />
      </svg>
    );
  }
  if (c.includes('kahvaltı') || c.includes('kahvalti')) {
    return (
      <svg {...base}>
        <circle cx="12" cy="12" r="4" />
        <path d="M12 2v2" /><path d="M12 20v2" />
        <path d="m4.93 4.93 1.41 1.41" /><path d="m17.66 17.66 1.41 1.41" />
        <path d="M2 12h2" /><path d="M20 12h2" />
      </svg>
    );
  }
  if (c.includes('içecek') || c.includes('icecek')) {
    return (
      <svg {...base}>
        <path d="M17 8h1a4 4 0 1 1 0 8h-1" />
        <path d="M3 8h14v9a4 4 0 0 1-4 4H7a4 4 0 0 1-4-4Z" />
        <line x1="6" y1="2" x2="6" y2="4" />
        <line x1="10" y1="2" x2="10" y2="4" />
      </svg>
    );
  }
  return (
    <svg {...base}>
      <path d="M3 2v7c0 1.1.9 2 2 2h4a2 2 0 0 0 2-2V2" />
      <path d="M7 2v20" />
      <path d="M21 15V2a5 5 0 0 0-5 5v6c0 1.1.9 2 2 2h3Zm0 0v7" />
    </svg>
  );
}

function getCategoryStyle(category) {
  const c = (category || '').toLowerCase();
  if (c.includes('tatlı') || c.includes('tatli')) return { cls: 'poster-tatli', icon: getCategoryIconSvg(c) };
  if (c.includes('salata')) return { cls: 'poster-salata', icon: getCategoryIconSvg(c) };
  if (c.includes('çorba') || c.includes('corba')) return { cls: 'poster-corba', icon: getCategoryIconSvg(c) };
  if (c.includes('kahvaltı') || c.includes('kahvalti')) return { cls: 'poster-kahvalti', icon: getCategoryIconSvg(c) };
  if (c.includes('atıştırmalık') || c.includes('atistirmalik')) return { cls: 'poster-atistirmalik', icon: getCategoryIconSvg(c) };
  if (c.includes('içecek') || c.includes('icecek')) return { cls: 'poster-icecek', icon: getCategoryIconSvg(c) };
  if (c.includes('turşu') || c.includes('tursu')) return { cls: 'poster-tursu', icon: getCategoryIconSvg(c) };
  return { cls: 'poster-ana', icon: getCategoryIconSvg(c) };
}

// Tarif Kartı (Görselsiz, Sıcak Editorial Poster Tasarım)
function RecipeCard({ recipe, isFav, onToggleFav, onOpen }) {
  const diffClass =
    recipe.difficulty === 'Kolay'
      ? 'diff-kolay'
      : recipe.difficulty === 'Orta'
      ? 'diff-orta'
      : 'diff-zor';
  const style = getCategoryStyle(recipe.category);

  return (
    <article className="recipe-card" onClick={() => onOpen(recipe)}>
      <div className={`recipe-poster ${style.cls}`}>
        <div style={{ display: 'flex', flexDirection: 'column', gap: 6, zIndex: 2 }}>
          <span className="recipe-cat-tag" style={{ position: 'static', alignSelf: 'flex-start' }}>
            {recipe.categoryLabel}
          </span>
          <span style={{ fontSize: '0.8rem', fontWeight: 600, color: 'var(--text-secondary)' }}>
            ★ {recipe.rating.toFixed(1)} • {recipe.servings} kişilik
          </span>
        </div>

        <span className="recipe-poster-icon" aria-hidden="true">{style.icon}</span>

        <button
          className={`fav-btn ${isFav ? 'active' : ''}`}
          aria-label={isFav ? 'Favorilerden çıkar' : 'Favorilere ekle'}
          onClick={(e) => {
            e.stopPropagation();
            onToggleFav(recipe.id);
          }}
        >
          {isFav ? '♥' : '♡'}
        </button>
      </div>

      <div className="recipe-body">
        <h3 className="recipe-title">{recipe.title}</h3>
        <p className="recipe-desc">{recipe.description}</p>
        {(recipe.protein > 0 || recipe.carbs > 0 || recipe.fat > 0) && (
          <div className="macro-pills">
            <span className="macro-pill">P {recipe.protein}g</span>
            <span className="macro-pill">K {recipe.carbs}g</span>
            <span className="macro-pill">Y {recipe.fat}g</span>
          </div>
        )}
        <div className="recipe-meta">
          <div className="recipe-meta-left">
            <span>⏱ {recipe.time} dk</span>
            <span>🔥 {recipe.calories} kcal</span>
          </div>
          <span className={`difficulty ${diffClass}`}>{recipe.difficulty}</span>
        </div>
      </div>
    </article>
  );
}

// Giriş / Kayıt Modal Ekranı
function AuthModal({ onClose, onSuccess }) {
  const [mode, setMode] = useState('login');
  const [name, setName] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState('');

  const handleSubmit = (e) => {
    e.preventDefault();
    if (!email.trim() || !password.trim()) {
      setError('Lütfen e-posta ve şifre alanlarını doldurun.');
      return;
    }
    if (mode === 'register' && !name.trim()) {
      setError('Lütfen adınızı girin.');
      return;
    }
    setError('');
    const displayName = mode === 'register' ? name.trim() : email.split('@')[0];
    onSuccess({ name: displayName, email: email.trim() });
  };

  return (
    <div className="modal-backdrop" onClick={onClose}>
      <div className="auth-modal" onClick={(e) => e.stopPropagation()}>
        <button className="modal-close" onClick={onClose} aria-label="Kapat">
          ✕
        </button>

        <div className="auth-visual">
          <img
            src="https://images.unsplash.com/photo-1556910103-1c02745aae4d?auto=format&fit=crop&w=900&q=85"
            alt="Sıcak mutfak atmosferi"
          />
          <div className="auth-visual-overlay">
            <span className="section-eyebrow">✨ AI Destekli Mutfak</span>
            <h2 className="serif" style={{ fontSize: '2rem', lineHeight: 1.15, marginBottom: 10 }}>
              Elindeki malzemeleri <span className="gradient-text">şölene</span> dönüştür.
            </h2>
            <p style={{ color: 'var(--text-secondary)', fontSize: '0.9rem' }}>
              Favori tariflerini kaydet, kişisel AI şefinle konuş ve haftalık menünü saniyeler içinde planla.
            </p>
          </div>
        </div>

        <div className="auth-form-side">
          <h3 className="serif" style={{ fontSize: '1.85rem' }}>
            {mode === 'login' ? 'Tekrar Hoş Geldin' : 'Hesap Oluştur'}
          </h3>
          <p style={{ color: 'var(--text-muted)', fontSize: '0.9rem', marginTop: 4 }}>
            {mode === 'login'
              ? 'Kaydettiğin tariflere ve AI şefine ulaşmak için giriş yap.'
              : 'Ücretsiz katıl, sana özel tarif önerilerini hemen keşfet.'}
          </p>

          <div className="auth-tabs">
            <button
              type="button"
              className={`auth-tab ${mode === 'login' ? 'active' : ''}`}
              onClick={() => { setMode('login'); setError(''); }}
            >
              Giriş Yap
            </button>
            <button
              type="button"
              className={`auth-tab ${mode === 'register' ? 'active' : ''}`}
              onClick={() => { setMode('register'); setError(''); }}
            >
              Kayıt Ol
            </button>
          </div>

          <form onSubmit={handleSubmit}>
            {mode === 'register' && (
              <div className="form-group">
                <label>Ad Soyad</label>
                <input
                  type="text"
                  placeholder="Örn: Sude Yılmaz"
                  value={name}
                  onChange={(e) => setName(e.target.value)}
                />
              </div>
            )}
            <div className="form-group">
              <label>E-posta</label>
              <input
                type="email"
                placeholder="ornek@mail.com"
                value={email}
                onChange={(e) => setEmail(e.target.value)}
              />
            </div>
            <div className="form-group">
              <label>Şifre</label>
              <input
                type="password"
                placeholder="••••••••"
                value={password}
                onChange={(e) => setPassword(e.target.value)}
              />
            </div>

            {error && (
              <p style={{ color: '#f08e89', fontSize: '0.84rem', marginBottom: 12 }}>{error}</p>
            )}

            <button type="submit" className="btn btn-primary" style={{ width: '100%', padding: '13px' }}>
              {mode === 'login' ? 'Giriş Yap' : 'Ücretsiz Başla'}
            </button>
          </form>
        </div>
      </div>
    </div>
  );
}

function getSubstitution(name) {
  const n = (name || '').toLowerCase();
  if (n.includes('krema')) return 'Krema yerine: 1 su bardağı süt + 1 yemek kaşığı tereyağı kullanabilirsin.';
  if (n.includes('tereyağı')) return 'Tereyağı yerine: Aynı miktarda zeytinyağı veya hindistan cevizi yağı tercih edebilirsin.';
  if (n.includes('un')) return 'Un yerine: Yulaf unu, tam buğday unu veya glutensiz pirinç unu kullanabilirsin.';
  if (n.includes('süt')) return 'Süt yerine: Badem sütü, yulaf sütü veya su + yoğurt karışımı deneyebilirsin.';
  if (n.includes('şeker')) return 'Şeker yerine: Bal, pekmez veya hurma özü ile daha doğal tatlandırabilirsin.';
  if (n.includes('yumurta')) return 'Yumurta yerine: 1 yemek kaşığı keten tohumu + 3 yemek kaşığı su veya yarım ezilmiş muz.';
  if (n.includes('yoğurt')) return 'Yoğurt yerine: Süzme yoğurt veya bitkisel yoğurt kullanabilirsin.';
  return 'İstersen bu malzemeyi benzer dokudaki taze bir alternatifle değiştirebilir veya AI Şef\'e sorabilirsin.';
}

// Tarif Detay Modalı (Porsiyon hesaplama, Adım işaretleme, Alışveriş Listesi, Planlayıcı, Not, Paylaş & Pişirme Modu)
function RecipeDetailModal({ recipe, isFav, note, onSaveNote, onShare, onToggleFav, onAddToShopping, onAddToPlan, onClose }) {
  const [servings, setServings] = useState(recipe.servings);
  const [doneSteps, setDoneSteps] = useState([]);
  const [activeSub, setActiveSub] = useState(null);
  const [focusMode, setFocusMode] = useState(false);
  const [focusIdx, setFocusIdx] = useState(0);
  const [timerSec, setTimerSec] = useState(0);
  const [timerRunning, setTimerRunning] = useState(false);
  const [planDay, setPlanDay] = useState('Pazartesi');
  const [planMeal, setPlanMeal] = useState('Akşam');

  React.useEffect(() => {
    if (!timerRunning || timerSec <= 0) return;
    const id = setInterval(() => {
      setTimerSec((s) => {
        if (s <= 1) {
          setTimerRunning(false);
          return 0;
        }
        return s - 1;
      });
    }, 1000);
    return () => clearInterval(id);
  }, [timerRunning, timerSec]);

  const ratio = servings / recipe.servings;
  const toggleStep = (idx) => {
    setDoneSteps((prev) =>
      prev.includes(idx) ? prev.filter((i) => i !== idx) : [...prev, idx]
    );
  };

  const formatTime = (sec) => {
    const m = String(Math.floor(sec / 60)).padStart(2, '0');
    const s = String(sec % 60).padStart(2, '0');
    return `${m}:${s}`;
  };

  if (focusMode) {
    const total = recipe.steps.length || 1;
    const pct = Math.round(((focusIdx + 1) / total) * 100);
    return (
      <div className="modal-backdrop" onClick={() => setFocusMode(false)}>
        <div
          className="detail-modal"
          style={{ padding: '42px 38px', maxWidth: 740, textAlign: 'center' }}
          onClick={(e) => e.stopPropagation()}
        >
          <button className="modal-close" onClick={() => setFocusMode(false)} aria-label="Pişirme modundan çık">
            ✕
          </button>
          <span className="section-eyebrow">Pişirme Modu • Adım {focusIdx + 1} / {total}</span>
          <h3 className="serif" style={{ fontSize: '1.65rem', marginBottom: 18 }}>{recipe.title}</h3>

          <div style={{ width: '100%', height: 6, background: 'var(--bg-elevated)', borderRadius: 99, overflow: 'hidden', marginBottom: 28 }}>
            <div style={{ width: `${pct}%`, height: '100%', background: 'var(--accent-gradient)', transition: 'width 0.3s ease' }} />
          </div>

          <p style={{ fontSize: '1.22rem', lineHeight: 1.65, minHeight: 100, marginBottom: 28 }}>
            {recipe.steps[focusIdx] || 'Afiyet olsun!'}
          </p>

          <div style={{ background: 'var(--bg-elevated)', border: '1px solid var(--border-subtle)', borderRadius: 18, padding: '16px 20px', marginBottom: 26, display: 'inline-flex', alignItems: 'center', gap: 14, flexWrap: 'wrap', justifyContent: 'center' }}>
            <strong style={{ fontFamily: 'monospace', fontSize: '1.4rem', color: 'var(--accent-gold)', minWidth: 72 }}>
              {formatTime(timerSec)}
            </strong>
            <button className="btn btn-secondary btn-sm" onClick={() => { setTimerSec((s) => s + 60); }}>+1 dk</button>
            <button className="btn btn-secondary btn-sm" onClick={() => { setTimerSec((s) => s + 300); }}>+5 dk</button>
            <button className="btn btn-primary btn-sm" onClick={() => setTimerRunning((r) => !r)}>
              {timerRunning ? 'Duraklat' : 'Başlat'}
            </button>
            <button className="btn btn-ghost btn-sm" onClick={() => { setTimerRunning(false); setTimerSec(0); }}>
              Sıfırla
            </button>
          </div>

          <div style={{ display: 'flex', justifyContent: 'center', gap: 12 }}>
            <button
              className="btn btn-secondary"
              disabled={focusIdx <= 0}
              style={{ opacity: focusIdx <= 0 ? 0.45 : 1 }}
              onClick={() => setFocusIdx((i) => Math.max(0, i - 1))}
            >
              ← Önceki Adım
            </button>
            {focusIdx < total - 1 ? (
              <button className="btn btn-primary" onClick={() => setFocusIdx((i) => Math.min(total - 1, i + 1))}>
                Sonraki Adım →
              </button>
            ) : (
              <button className="btn btn-primary" onClick={() => setFocusMode(false)}>
                Tamamlandı ✓
              </button>
            )}
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="modal-backdrop" onClick={onClose}>
      <div className="detail-modal" onClick={(e) => e.stopPropagation()}>
        <button className="modal-close" onClick={onClose} aria-label="Kapat">
          ✕
        </button>

        <div className={`detail-poster-hero ${getCategoryStyle(recipe.category).cls}`}>
          <div>
            <span className="section-eyebrow">{recipe.categoryLabel}</span>
            <h2 className="serif" style={{ fontSize: 'clamp(1.6rem, 3vw, 2.3rem)', lineHeight: 1.15 }}>
              {recipe.title}
            </h2>
          </div>
          <span style={{ fontSize: '3.6rem', lineHeight: 1 }} aria-hidden="true">
            {getCategoryStyle(recipe.category).icon}
          </span>
        </div>

        <div className="detail-body">
          <p style={{ color: 'var(--text-secondary)', marginBottom: 22 }}>{recipe.description}</p>

          <div className="detail-stats">
            <div className="stat-box">
              <strong>{recipe.time} dk</strong>
              <span>Toplam Süre</span>
            </div>
            <div className="stat-box">
              <strong>{recipe.calories} kcal</strong>
              <span>Porsiyon Kalori</span>
            </div>
            <div className="stat-box">
              <strong>{recipe.difficulty}</strong>
              <span>Zorluk</span>
            </div>
            <div className="stat-box">
              <strong>★ {recipe.rating.toFixed(1)}</strong>
              <span>Puan</span>
            </div>
          </div>

          {(recipe.protein > 0 || recipe.carbs > 0 || recipe.fat > 0) && (
            <div className="detail-stats" style={{ gridTemplateColumns: 'repeat(3, 1fr)', marginTop: -12 }}>
              <div className="stat-box">
                <strong>{recipe.protein} g</strong>
                <span>Protein</span>
              </div>
              <div className="stat-box">
                <strong>{recipe.carbs} g</strong>
                <span>Karbonhidrat</span>
              </div>
              <div className="stat-box">
                <strong>{recipe.fat} g</strong>
                <span>Yağ</span>
              </div>
            </div>
          )}

          <div className="detail-grid">
            <div>
              <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', marginBottom: 14 }}>
                <h4 className="serif" style={{ fontSize: '1.35rem' }}>Malzemeler</h4>
                <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
                  <button
                    className="btn btn-secondary btn-sm"
                    onClick={() => setServings((s) => Math.max(1, s - 1))}
                  >
                    −
                  </button>
                  <span style={{ fontSize: '0.88rem', minWidth: 58, textAlign: 'center' }}>
                    {servings} kişi
                  </span>
                  <button
                    className="btn btn-secondary btn-sm"
                    onClick={() => setServings((s) => Math.min(12, s + 1))}
                  >
                    +
                  </button>
                </div>
              </div>

              {recipe.ingredients.map((item, idx) => (
                <div
                  className="ingredient-item"
                  key={idx}
                  style={{ cursor: 'pointer', flexDirection: 'column', alignItems: 'stretch', gap: 4 }}
                  onClick={() => setActiveSub(activeSub === idx ? null : idx)}
                  title="İkame önerisi için tıkla"
                >
                  <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
                    <span>{item.name}</span>
                    <strong style={{ color: 'var(--accent-gold)' }}>
                      {Number((item.amount * ratio).toFixed(1))} {item.unit}
                    </strong>
                  </div>
                  {activeSub === idx && (
                    <div style={{ fontSize: '0.78rem', color: 'var(--accent-gold)', paddingTop: 2 }}>
                      Alternatif: {getSubstitution(item.name)}
                    </div>
                  )}
                </div>
              ))}

              <button
                className={`btn ${isFav ? 'btn-secondary' : 'btn-primary'}`}
                style={{ width: '100%', marginTop: 20 }}
                onClick={() => onToggleFav(recipe.id)}
              >
                {isFav ? '♥ Favorilerden Çıkar' : '♡ Favorilere Kaydet'}
              </button>

              {onAddToShopping && (
                <button
                  className="btn btn-secondary"
                  style={{ width: '100%', marginTop: 10 }}
                  onClick={() =>
                    onAddToShopping(
                      recipe.ingredients.map((ing) => ({
                        name: ing.name,
                        amount: `${Number((ing.amount * ratio).toFixed(1))} ${ing.unit}`.trim(),
                        recipeTitle: recipe.title,
                      }))
                    )
                  }
                >
                  Alışveriş Listesine Ekle
                </button>
              )}

              {onAddToPlan && (
                <div style={{ marginTop: 14, display: 'flex', gap: 8, flexWrap: 'wrap' }}>
                  <select className="select-dark" style={{ flex: 1 }} value={planDay} onChange={(e) => setPlanDay(e.target.value)}>
                    {['Pazartesi', 'Salı', 'Çarşamba', 'Perşembe', 'Cuma', 'Cumartesi', 'Pazar'].map((d) => (
                      <option key={d} value={d}>{d}</option>
                    ))}
                  </select>
                  <select className="select-dark" value={planMeal} onChange={(e) => setPlanMeal(e.target.value)}>
                    <option value="Kahvaltı">Kahvaltı</option>
                    <option value="Öğle">Öğle</option>
                    <option value="Akşam">Akşam</option>
                  </select>
                  <button
                    className="btn btn-secondary btn-sm"
                    style={{ width: '100%' }}
                    onClick={() => onAddToPlan(planDay, planMeal, recipe)}
                  >
                    Plana Ekle ({planDay} • {planMeal})
                  </button>
                </div>
              )}
            </div>

            <div>
              <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', gap: 10, marginBottom: 14, flexWrap: 'wrap' }}>
                <h4 className="serif" style={{ fontSize: '1.35rem' }}>
                  Hazırlanışı
                </h4>
                <button className="btn btn-primary btn-sm" onClick={() => { setFocusIdx(0); setFocusMode(true); }}>
                  Pişirme Modu (Zamanlayıcı)
                </button>
              </div>
              {recipe.steps.map((step, idx) => (
                <div
                  key={idx}
                  className={`step-item ${doneSteps.includes(idx) ? 'done' : ''}`}
                  onClick={() => toggleStep(idx)}
                >
                  <span className="step-num">{doneSteps.includes(idx) ? '✓' : idx + 1}</span>
                  <span style={{ fontSize: '0.92rem' }}>{step}</span>
                </div>
              ))}

              <div className="chef-tip">
                <strong style={{ color: 'var(--accent-gold)' }}>AI Şef İpucu:</strong>{' '}
                {recipe.chefTip}
              </div>

              <div style={{ marginTop: 18 }}>
                <label style={{ display: 'block', fontSize: '0.82rem', fontWeight: 600, color: 'var(--text-secondary)', marginBottom: 6 }}>
                  Kişisel Tarif Notum
                </label>
                <textarea
                  value={note || ''}
                  onChange={(e) => onSaveNote && onSaveNote(recipe.id, e.target.value)}
                  placeholder="Örn: Tuzu biraz az koy, 5 dk fazla pişir…"
                  rows={2}
                  style={{
                    width: '100%',
                    background: 'var(--bg-input)',
                    border: '1px solid var(--border-subtle)',
                    borderRadius: 12,
                    padding: '10px 12px',
                    fontSize: '0.88rem',
                    outline: 'none',
                    resize: 'vertical',
                  }}
                />
              </div>

              <div style={{ display: 'flex', gap: 10, marginTop: 14, flexWrap: 'wrap' }}>
                <button className="btn btn-secondary btn-sm" onClick={() => onShare && onShare(recipe)}>
                  Paylaş / Kopyala
                </button>
                <button className="btn btn-secondary btn-sm" onClick={() => window.print()}>
                  Yazdır
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}

// AI Şef Sohbet Ekranı
function AIChefChat() {
  const [messages, setMessages] = useState([
    {
      role: 'ai',
      text: 'Merhaba! 👋 Ben senin kişisel AI mutfak asistanınım. Dolabındaki malzemeleri yaz, süreni söyle ya da canının ne çektiğini anlat — sana özel şahane bir tarif hazırlayayım.',
    },
  ]);
  const [input, setInput] = useState('');
  const [thinking, setThinking] = useState(false);

  const sendMessage = (text) => {
    const clean = (text ?? input).trim();
    if (!clean) return;
    setMessages((prev) => [...prev, { role: 'user', text: clean }]);
    setInput('');
    setThinking(true);
    setTimeout(() => {
      const reply = window.generateAIReply(clean);
      setMessages((prev) => [...prev, { role: 'ai', text: reply }]);
      setThinking(false);
    }, 550);
  };

  return (
    <div className="ai-chat-shell">
      <div className="ai-chat-header">
        <div>
          <h3 className="serif" style={{ fontSize: '1.35rem' }}>✨ AI Şef Asistanı</h3>
          <span style={{ fontSize: '0.8rem', color: 'var(--text-muted)' }}>
            Malzeme bazlı tarif üretimi & akıllı ikame önerileri
          </span>
        </div>
        <span className="ai-status">
          <span className="ai-dot" /> Çevrimiçi
        </span>
      </div>

      <div className="ai-messages">
        {messages.map((m, i) => (
          <div key={i} className={`msg ${m.role === 'ai' ? 'msg-ai' : 'msg-user'}`}>
            <pre>{m.text}</pre>
          </div>
        ))}
        {thinking && (
          <div className="msg msg-ai" style={{ color: 'var(--text-muted)' }}>
            Tarif hazırlanıyor…
          </div>
        )}
      </div>

      <div className="ai-quick-prompts">
        {window.QUICK_AI_PROMPTS.map((q, i) => (
          <button key={i} className="chip" style={{ padding: '7px 14px', fontSize: '0.8rem' }} onClick={() => sendMessage(q)}>
            {q}
          </button>
        ))}
      </div>

      <form
        className="ai-input-bar"
        onSubmit={(e) => {
          e.preventDefault();
          sendMessage();
        }}
      >
        <input
          type="text"
          placeholder="Örn: Elimde yumurta, ıspanak ve beyaz peynir var…"
          value={input}
          onChange={(e) => setInput(e.target.value)}
        />
        <button type="submit" className="btn btn-primary btn-sm">
          Gönder
        </button>
      </form>
    </div>
  );
}

// Alışveriş Listesi Sayfası
function ShoppingListPage({ items, onToggle, onRemove, onClearDone, onAddCustom }) {
  const [text, setText] = useState('');
  const doneCount = items.filter((i) => i.done).length;

  const handleAdd = (e) => {
    e.preventDefault();
    if (!text.trim()) return;
    onAddCustom(text.trim());
    setText('');
  };

  return (
    <section className="section">
      <div className="section-header">
        <div>
          <span className="section-eyebrow">Mutfak Listesi</span>
          <h1 className="section-title">Alışveriş Listem</h1>
          <p className="section-subtitle">
            {items.length} malzeme ({doneCount} tamamlandı)
          </p>
        </div>
        {doneCount > 0 && (
          <button className="btn btn-secondary btn-sm" onClick={onClearDone}>
            Tamamlananları Temizle
          </button>
        )}
      </div>

      <form className="hero-search" style={{ maxWidth: 620, marginBottom: 24 }} onSubmit={handleAdd}>
        <input
          type="text"
          placeholder="Listeye malzeme ekle… (örn: 2 adet avokado)"
          value={text}
          onChange={(e) => setText(e.target.value)}
        />
        <button type="submit" className="btn btn-primary btn-sm">
          Ekle
        </button>
      </form>

      {items.length > 0 ? (
        <div style={{ background: 'var(--bg-surface)', border: '1px solid var(--border-subtle)', borderRadius: 20, padding: '10px 22px' }}>
          {items.map((item) => (
            <div
              key={item.id}
              style={{
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'space-between',
                gap: 12,
                padding: '13px 0',
                borderBottom: '1px dashed var(--border-subtle)',
                opacity: item.done ? 0.52 : 1,
              }}
            >
              <label style={{ display: 'flex', alignItems: 'center', gap: 12, cursor: 'pointer', flex: 1 }}>
                <input
                  type="checkbox"
                  checked={item.done}
                  onChange={() => onToggle(item.id)}
                  style={{ width: 18, height: 18, accentColor: 'var(--accent-primary)' }}
                />
                <span style={{ textDecoration: item.done ? 'line-through' : 'none', fontWeight: 500 }}>
                  {item.name}
                  {item.amount ? <span style={{ color: 'var(--accent-gold)', marginLeft: 8, fontSize: '0.88rem' }}>{item.amount}</span> : null}
                </span>
              </label>
              <button className="btn btn-ghost btn-sm" onClick={() => onRemove(item.id)} aria-label="Sil">
                ✕
              </button>
            </div>
          ))}
        </div>
      ) : (
        <div className="empty-state">
          <h3 className="serif" style={{ fontSize: '1.5rem', marginBottom: 8 }}>
            Alışveriş listen henüz boş
          </h3>
          <p style={{ color: 'var(--text-muted)' }}>
            Herhangi bir tarifin detayına girip "Alışveriş Listesine Ekle" butonuna tıklayabilir veya yukarıdan manuel ekleyebilirsin.
          </p>
        </div>
      )}
    </section>
  );
}

// Haftalık Öğün Planlayıcı Sayfası
function MealPlannerPage({ plan, onRemove, onOpenRecipe }) {
  const days = ['Pazartesi', 'Salı', 'Çarşamba', 'Perşembe', 'Cuma', 'Cumartesi', 'Pazar'];
  const meals = ['Kahvaltı', 'Öğle', 'Akşam'];

  return (
    <section className="section">
      <div className="section-header">
        <div>
          <span className="section-eyebrow">Haftalık Program</span>
          <h1 className="section-title">Öğün Planlayıcı</h1>
          <p className="section-subtitle">
            Tarif detaylarından istediğin gün ve öğüne tarif ekleyebilirsin.
          </p>
        </div>
      </div>

      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(290px, 1fr))', gap: 18 }}>
        {days.map((day) => {
          const dayItems = meals.map((m) => plan[`${day}_${m}`]).filter(Boolean);
          const totalCal = dayItems.reduce((sum, r) => sum + (r.calories || 0), 0);

          return (
            <div
              key={day}
              style={{
                background: 'var(--bg-surface)',
                border: '1px solid var(--border-subtle)',
                borderRadius: 20,
                padding: 20,
                display: 'flex',
                flexDirection: 'column',
                gap: 12,
              }}
            >
              <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', borderBottom: '1px solid var(--border-subtle)', paddingBottom: 8 }}>
                <h3 className="serif" style={{ fontSize: '1.25rem' }}>{day}</h3>
                <span style={{ fontSize: '0.8rem', fontWeight: 600, color: 'var(--accent-gold)' }}>
                  {totalCal} / 2000 kcal
                </span>
              </div>
              <div style={{ width: '100%', height: 5, background: 'var(--bg-elevated)', borderRadius: 99, overflow: 'hidden', marginTop: -4 }}>
                <div
                  style={{
                    width: `${Math.min(100, Math.round((totalCal / 2000) * 100))}%`,
                    height: '100%',
                    background: totalCal > 2000 ? 'var(--accent-berry)' : 'var(--accent-gradient)',
                    transition: 'width 0.3s ease',
                  }}
                />
              </div>

              {meals.map((meal) => {
                const key = `${day}_${meal}`;
                const entry = plan[key];
                return (
                  <div
                    key={meal}
                    style={{
                      background: 'var(--bg-elevated)',
                      border: '1px solid var(--border-subtle)',
                      borderRadius: 12,
                      padding: '10px 12px',
                      display: 'flex',
                      alignItems: 'center',
                      justifyContent: 'space-between',
                      gap: 8,
                    }}
                  >
                    <div style={{ minWidth: 0 }}>
                      <div style={{ fontSize: '0.72rem', textTransform: 'uppercase', letterSpacing: '0.08em', color: 'var(--text-muted)' }}>
                        {meal}
                      </div>
                      {entry ? (
                        <button
                          onClick={() => onOpenRecipe(entry)}
                          style={{ fontSize: '0.88rem', fontWeight: 600, textAlign: 'left', color: 'var(--text-primary)', marginTop: 2 }}
                        >
                          {entry.title}
                        </button>
                      ) : (
                        <span style={{ fontSize: '0.82rem', color: 'var(--text-muted)' }}>Planlanmadı</span>
                      )}
                    </div>
                    {entry && (
                      <button className="btn btn-ghost btn-sm" onClick={() => onRemove(key)} aria-label="Kaldır">
                        ✕
                      </button>
                    )}
                  </div>
                );
              })}
            </div>
          );
        })}
      </div>
    </section>
  );
}
