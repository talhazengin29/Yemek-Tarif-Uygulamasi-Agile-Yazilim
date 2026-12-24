const { useState, useMemo, useEffect } = React;
const PAGE_SIZE = 24;

function App() {
  const [theme, setTheme] = useState(() => {
    try {
      return localStorage.getItem('mutfak_theme') || 'light';
    } catch {
      return 'light';
    }
  });
  const [recipes, setRecipes] = useState(window.RECIPES);
  const [loading, setLoading] = useState(true);
  const [activePage, setActivePage] = useState('home');
  const [searchQuery, setSearchQuery] = useState('');
  const [selectedCategory, setSelectedCategory] = useState('tumu');
  const [difficultyFilter, setDifficultyFilter] = useState('tumu');
  const [maxTimeFilter, setMaxTimeFilter] = useState('tumu');
  const [calorieFilter, setCalorieFilter] = useState('tumu');
  const [allergenFilter, setAllergenFilter] = useState('tumu');
  const [methodFilter, setMethodFilter] = useState('tumu');
  const [sortBy, setSortBy] = useState('popular');
  const [shoppingList, setShoppingList] = useState(() => {
    try { return JSON.parse(localStorage.getItem('mutfak_list') || '[]'); } catch { return []; }
  });
  const [mealPlan, setMealPlan] = useState(() => {
    try { return JSON.parse(localStorage.getItem('mutfak_plan') || '{}'); } catch { return {}; }
  });
  const [recipeNotes, setRecipeNotes] = useState(() => {
    try { return JSON.parse(localStorage.getItem('mutfak_notes') || '{}'); } catch { return {}; }
  });
  const [recentIds, setRecentIds] = useState(() => {
    try { return JSON.parse(localStorage.getItem('mutfak_recent') || '[]'); } catch { return []; }
  });
  const [page, setPage] = useState(1);
  const [favorites, setFavorites] = useState(() => {
    try {
      return JSON.parse(localStorage.getItem('mutfak_favs') || '[1]');
    } catch {
      return [1];
    }
  });
  const [selectedRecipe, setSelectedRecipe] = useState(null);
  const [authOpen, setAuthOpen] = useState(false);
  const [user, setUser] = useState(null);
  const [toast, setToast] = useState('');

  useEffect(() => {
    document.documentElement.setAttribute('data-theme', theme);
    try {
      localStorage.setItem('mutfak_theme', theme);
    } catch {}
  }, [theme]);

  useEffect(() => {
    fetch('data/recipes.json')
      .then((res) => (res.ok ? res.json() : Promise.reject(new Error('HTTP ' + res.status))))
      .then((data) => {
        if (Array.isArray(data) && data.length > 0) {
          setRecipes(data);
        }
      })
      .catch(() => {
        // Fallback stays as window.RECIPES
      })
      .finally(() => setLoading(false));
  }, []);

  useEffect(() => {
    try {
      localStorage.setItem('mutfak_favs', JSON.stringify(favorites));
    } catch {}
  }, [favorites]);

  useEffect(() => {
    try {
      localStorage.setItem('mutfak_list', JSON.stringify(shoppingList));
    } catch {}
  }, [shoppingList]);

  useEffect(() => {
    try {
      localStorage.setItem('mutfak_plan', JSON.stringify(mealPlan));
    } catch {}
  }, [mealPlan]);

  useEffect(() => {
    try {
      localStorage.setItem('mutfak_notes', JSON.stringify(recipeNotes));
    } catch {}
  }, [recipeNotes]);

  useEffect(() => {
    try {
      localStorage.setItem('mutfak_recent', JSON.stringify(recentIds));
    } catch {}
  }, [recentIds]);

  useEffect(() => {
    const onKeyDown = (e) => {
      if (e.key === 'Escape') {
        setSelectedRecipe(null);
        setAuthOpen(false);
      } else if (e.key === '/' && document.activeElement.tagName !== 'INPUT' && document.activeElement.tagName !== 'TEXTAREA') {
        e.preventDefault();
        setActivePage('recipes');
        setTimeout(() => {
          const inp = document.querySelector('.search-input-wrap input');
          if (inp) inp.focus();
        }, 60);
      }
    };
    window.addEventListener('keydown', onKeyDown);
    return () => window.removeEventListener('keydown', onKeyDown);
  }, []);

  const openRecipeDetail = (recipe) => {
    setSelectedRecipe(recipe);
    setRecentIds((prev) => [recipe.id, ...prev.filter((id) => id !== recipe.id)].slice(0, 4));
  };

  const handleSaveNote = (id, text) => {
    setRecipeNotes((prev) => ({ ...prev, [id]: text }));
  };

  const handleShareRecipe = (recipe) => {
    const shareText = `${recipe.title} (${recipe.time} dk • ${recipe.calories} kcal)\nMalzemeler: ${recipe.ingredients.map((i) => i.name).join(', ')}`;
    if (navigator.share) {
      navigator.share({ title: recipe.title, text: shareText }).catch(() => {});
    } else if (navigator.clipboard) {
      navigator.clipboard.writeText(shareText).then(() => showToast('Tarif panoya kopyalandı!'));
    } else {
      showToast('Paylaşım hazır: ' + recipe.title);
    }
  };

  useEffect(() => {
    setPage(1);
  }, [selectedCategory, difficultyFilter, maxTimeFilter, calorieFilter, allergenFilter, methodFilter, searchQuery, sortBy]);

  const toggleTheme = () => {
    setTheme((prev) => (prev === 'dark' ? 'light' : 'dark'));
  };

  const showToast = (msg) => {
    setToast(msg);
    setTimeout(() => setToast(''), 2600);
  };

  const toggleFav = (id) => {
    setFavorites((prev) => {
      const exists = prev.includes(id);
      showToast(exists ? 'Favorilerden çıkarıldı' : 'Favorilere kaydedildi ♥');
      return exists ? prev.filter((x) => x !== id) : [...prev, id];
    });
  };

  const filteredRecipes = useMemo(() => {
    let list = [...recipes];
    if (selectedCategory !== 'tumu') {
      list = list.filter((r) => r.category === selectedCategory);
    }
    if (difficultyFilter !== 'tumu') {
      list = list.filter((r) => r.difficulty.toLowerCase() === difficultyFilter);
    }
    if (maxTimeFilter !== 'tumu') {
      list = list.filter((r) => r.time <= Number(maxTimeFilter));
    }
    if (calorieFilter === 'low') {
      list = list.filter((r) => r.calories > 0 && r.calories <= 250);
    } else if (calorieFilter === 'mid') {
      list = list.filter((r) => r.calories > 0 && r.calories <= 450);
    } else if (calorieFilter === 'high') {
      list = list.filter((r) => r.calories > 450);
    }
    if (allergenFilter !== 'tumu') {
      const bannedMap = {
        glutensiz: ['un', 'makarna', 'ekmek', 'galeta', 'börek', 'yufka', 'bulgur', 'irmik', 'bisküvi', 'pasta'],
        laktozsuz: ['süt', 'yoğurt', 'peynir', 'kaşar', 'tereyağı', 'krema', 'kaymak', 'labne'],
        yumurtasiz: ['yumurta'],
        kuruyemissiz: ['fıstık', 'ceviz', 'badem', 'fındık', 'kaju'],
      };
      const banned = bannedMap[allergenFilter] || [];
      list = list.filter((r) => {
        const text = (r.title + ' ' + (r.ingredients || []).map((i) => i.name).join(' ')).toLowerCase();
        return !banned.some((w) => text.includes(w));
      });
    }
    if (methodFilter !== 'tumu') {
      list = list.filter((r) => (r.description + ' ' + r.title).toLowerCase().includes(methodFilter));
    }
    if (searchQuery.trim()) {
      const q = searchQuery.toLowerCase();
      list = list.filter(
        (r) =>
          r.title.toLowerCase().includes(q) ||
          r.categoryLabel.toLowerCase().includes(q) ||
          (r.ingredients && r.ingredients.some((ing) => ing.name.toLowerCase().includes(q)))
      );
    }
    if (sortBy === 'time') list.sort((a, b) => a.time - b.time);
    else if (sortBy === 'calories') list.sort((a, b) => a.calories - b.calories);
    else if (sortBy === 'protein') list.sort((a, b) => b.protein - a.protein);
    else if (sortBy === 'title') list.sort((a, b) => a.title.localeCompare(b.title, 'tr'));
    else list.sort((a, b) => b.rating - a.rating);
    return list;
  }, [recipes, selectedCategory, difficultyFilter, maxTimeFilter, calorieFilter, allergenFilter, methodFilter, searchQuery, sortBy]);

  const activeFilterCount =
    (selectedCategory !== 'tumu' ? 1 : 0) +
    (difficultyFilter !== 'tumu' ? 1 : 0) +
    (maxTimeFilter !== 'tumu' ? 1 : 0) +
    (calorieFilter !== 'tumu' ? 1 : 0) +
    (allergenFilter !== 'tumu' ? 1 : 0) +
    (methodFilter !== 'tumu' ? 1 : 0) +
    (searchQuery.trim() ? 1 : 0);

  const resetAllFilters = () => {
    setSearchQuery('');
    setSelectedCategory('tumu');
    setDifficultyFilter('tumu');
    setMaxTimeFilter('tumu');
    setCalorieFilter('tumu');
    setAllergenFilter('tumu');
    setMethodFilter('tumu');
    setSortBy('popular');
  };

  const handleLuckyRecipe = () => {
    const pool = filteredRecipes.length > 0 ? filteredRecipes : recipes;
    if (pool.length === 0) return;
    const pick = pool[Math.floor(Math.random() * pool.length)];
    setSelectedRecipe(pick);
    showToast(`Şansına: ${pick.title}`);
  };

  const addIngredientsToShopping = (newItems) => {
    setShoppingList((prev) => [
      ...prev,
      ...newItems.map((it, idx) => ({ id: `${Date.now()}_${idx}`, name: it.name, amount: it.amount, done: false })),
    ]);
    showToast(`${newItems.length} malzeme alışveriş listesine eklendi`);
  };

  const addRecipeToPlan = (day, meal, recipe) => {
    setMealPlan((prev) => ({ ...prev, [`${day}_${meal}`]: recipe }));
    showToast(`${day} • ${meal} planına eklendi`);
  };

  const totalPages = Math.max(1, Math.ceil(filteredRecipes.length / PAGE_SIZE));
  const pagedRecipes = useMemo(() => {
    const start = (page - 1) * PAGE_SIZE;
    return filteredRecipes.slice(start, start + PAGE_SIZE);
  }, [filteredRecipes, page]);

  const favoriteRecipes = useMemo(
    () => recipes.filter((r) => favorites.includes(r.id)),
    [recipes, favorites]
  );

  const recentRecipes = useMemo(
    () => recentIds.map((id) => recipes.find((r) => r.id === id)).filter(Boolean),
    [recentIds, recipes]
  );

  const featuredRecipe = recipes[0] || window.RECIPES[0];
  const homePreviewRecipes = useMemo(() => recipes.slice(0, 6), [recipes]);

  const handleHeroSearch = (e) => {
    e.preventDefault();
    setActivePage('recipes');
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  return (
    <div>
      <Navbar
        activePage={activePage}
        setActivePage={(p) => {
          setActivePage(p);
          window.scrollTo({ top: 0, behavior: 'smooth' });
        }}
        favCount={favorites.length}
        listCount={shoppingList.filter((i) => !i.done).length}
        user={user}
        onOpenAuth={() => setAuthOpen(true)}
        onLogout={() => {
          setUser(null);
          showToast('Çıkış yapıldı');
        }}
        theme={theme}
        onToggleTheme={toggleTheme}
      />

      <main className="container">
        {/* ==================== ANA SAYFA ==================== */}
        {activePage === 'home' && (
          <>
            <section className="hero">
              <div className="hero-grid">
                <div>
                  <span className="hero-pill">✨ Yapay Zekâ Destekli Mutfak Deneyimi</span>
                  <h1 className="hero-title">
                    Sıcak sofralar, <span className="gradient-text">akıllı</span> tariflerle başlar.
                  </h1>
                  <p className="hero-desc">
                    Dolabındaki malzemeleri yaz, sürene ve damak tadına göre{' '}
                    <strong>{recipes.length.toLocaleString('tr-TR')}</strong> gerçek tarif arasından en iştah açıcı olanı saniyeler içinde keşfet.
                  </p>

                  <form className="hero-search" onSubmit={handleHeroSearch}>
                    <span style={{ color: 'var(--text-muted)' }}>🔍</span>
                    <input
                      type="text"
                      placeholder="Tarif veya malzeme ara… (örn: köfte, çorba, kek)"
                      value={searchQuery}
                      onChange={(e) => setSearchQuery(e.target.value)}
                    />
                    <button type="submit" className="btn btn-primary btn-sm">
                      Ara
                    </button>
                  </form>

                  <div style={{ display: 'flex', gap: 12, flexWrap: 'wrap' }}>
                    <button className="btn btn-primary" onClick={() => setActivePage('ai')}>
                      ✨ AI Şef'e Sor
                    </button>
                    <button className="btn btn-secondary" onClick={() => setActivePage('recipes')}>
                      Tüm Tarifleri Gör ({recipes.length.toLocaleString('tr-TR')})
                    </button>
                  </div>

                  <div className="hero-stats">
                    <div className="hero-stat">
                      <strong>{recipes.length.toLocaleString('tr-TR')}</strong>
                      <span>Gerçek Tarif</span>
                    </div>
                    <div className="hero-stat">
                      <strong>8</strong>
                      <span>Kategori</span>
                    </div>
                    <div className="hero-stat">
                      <strong>7/24</strong>
                      <span>AI Şef Desteği</span>
                    </div>
                  </div>
                </div>

                <div className="hero-visual">
                  <div className="hero-card" style={{ cursor: 'default' }}>
                    <img
                      src="assets/hero-art.jpg"
                      alt="Akıllı Mutfak — sıcak sofra atmosferi"
                      style={{ objectFit: 'cover' }}
                    />
                  </div>

                  <div className="hero-floating">
                    <div className="hero-floating-icon">✨</div>
                    <div>
                      <strong>{loading ? 'Tarifler yükleniyor…' : 'Akıllı Mutfak Hazır'}</strong>
                      <span>{recipes.length.toLocaleString('tr-TR')} özgün tarif keşfetmeye hazır</span>
                    </div>
                  </div>
                </div>
              </div>
            </section>

            {/* Kategoriler */}
            <section className="section" style={{ paddingTop: 18 }}>
              <div className="category-strip">
                {window.CATEGORIES.map((cat) => (
                  <button
                    key={cat.id}
                    className={`chip ${selectedCategory === cat.id ? 'active' : ''}`}
                    onClick={() => {
                      setSelectedCategory(cat.id);
                      setActivePage('recipes');
                    }}
                  >
                    <span>{cat.icon}</span>
                    <span>{cat.label}</span>
                  </button>
                ))}
              </div>
            </section>

            {/* Son Bakılan Tarifler */}
            {recentRecipes.length > 0 && (
              <section className="section" style={{ paddingTop: 0, paddingBottom: 12 }}>
                <div className="section-header" style={{ marginBottom: 16 }}>
                  <div>
                    <span className="section-eyebrow">Kaldığın Yerden</span>
                    <h2 className="section-title" style={{ fontSize: '1.6rem' }}>Son Bakılan Tarifler</h2>
                  </div>
                </div>
                <div className="recipes-grid">
                  {recentRecipes.map((recipe) => (
                    <RecipeCard
                      key={recipe.id}
                      recipe={recipe}
                      isFav={favorites.includes(recipe.id)}
                      onToggleFav={toggleFav}
                      onOpen={openRecipeDetail}
                    />
                  ))}
                </div>
              </section>
            )}

            {/* Popüler Tarifler */}
            <section className="section" style={{ paddingTop: 12 }}>
              <div className="section-header">
                <div>
                  <span className="section-eyebrow">🔥 Editör Seçimi</span>
                  <h2 className="section-title">Öne Çıkan Tarifler</h2>
                  <p className="section-subtitle">En çok beğenilen ve denenen iştah açıcı lezzetler.</p>
                </div>
                <button className="btn btn-secondary btn-sm" onClick={() => setActivePage('recipes')}>
                  Tümünü Gör ({recipes.length.toLocaleString('tr-TR')}) →
                </button>
              </div>

              <div className="recipes-grid">
                {homePreviewRecipes.map((recipe) => (
                  <RecipeCard
                    key={recipe.id}
                    recipe={recipe}
                    isFav={favorites.includes(recipe.id)}
                    onToggleFav={toggleFav}
                    onOpen={openRecipeDetail}
                  />
                ))}
              </div>
            </section>

            {/* AI Şef Tanıtım Banner */}
            <section className="section">
              <div className="ai-banner">
                <div>
                  <span className="section-eyebrow">✨ Akıllı Mutfak</span>
                  <h2 className="section-title" style={{ marginBottom: 12 }}>
                    "Bugün ne pişirsem?" derdine <span className="gradient-text">son.</span>
                  </h2>
                  <p style={{ color: 'var(--text-secondary)', marginBottom: 22 }}>
                    Dolabında kalan 3 malzemeyi yaz; AI Şef saniyeler içinde tam ölçülü, adım adım ve şef ipuçlu tarifini oluştursun.
                  </p>
                  <button className="btn btn-primary" onClick={() => setActivePage('ai')}>
                    AI Şef ile Sohbete Başla →
                  </button>
                </div>
                <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
                  {window.QUICK_AI_PROMPTS.slice(0, 3).map((prompt, i) => (
                    <button
                      key={i}
                      className="btn btn-secondary"
                      style={{ justifyContent: 'flex-start', borderRadius: 14, textAlign: 'left' }}
                      onClick={() => setActivePage('ai')}
                    >
                      ✨ {prompt}
                    </button>
                  ))}
                </div>
              </div>
            </section>
          </>
        )}

        {/* ==================== TARİFLER SAYFASI ==================== */}
        {activePage === 'recipes' && (
          <section className="section">
            <div className="section-header">
              <div>
                <span className="section-eyebrow">📖 Tarif Kitaplığı</span>
                <h1 className="section-title">Tüm Tarifler</h1>
                <p className="section-subtitle">
                  {filteredRecipes.length.toLocaleString('tr-TR')} tarif bulundu • Sayfa {page} / {totalPages}
                </p>
              </div>
            </div>

            <div className="filter-bar">
              <div className="search-input-wrap">
                <span className="search-icon">🔍</span>
                <input
                  type="text"
                  placeholder="Tarif veya malzeme ara…"
                  value={searchQuery}
                  onChange={(e) => setSearchQuery(e.target.value)}
                />
              </div>

              <div style={{ display: 'flex', gap: 10, flexWrap: 'wrap', alignItems: 'center' }}>
                <select
                  className="select-dark"
                  value={maxTimeFilter}
                  onChange={(e) => setMaxTimeFilter(e.target.value)}
                  aria-label="Süre filtresi"
                >
                  <option value="tumu">Tüm Süreler</option>
                  <option value="15">15 dk ve altı</option>
                  <option value="30">30 dk ve altı</option>
                  <option value="60">60 dk ve altı</option>
                </select>
                <select
                  className="select-dark"
                  value={calorieFilter}
                  onChange={(e) => setCalorieFilter(e.target.value)}
                  aria-label="Kalori filtresi"
                >
                  <option value="tumu">Tüm Kaloriler</option>
                  <option value="low">Hafif (≤ 250 kcal)</option>
                  <option value="mid">Dengeli (≤ 450 kcal)</option>
                  <option value="high">Doyurucu (450+ kcal)</option>
                </select>
                <select
                  className="select-dark"
                  value={difficultyFilter}
                  onChange={(e) => setDifficultyFilter(e.target.value)}
                  aria-label="Zorluk filtresi"
                >
                  <option value="tumu">Tüm Zorluklar</option>
                  <option value="kolay">Kolay</option>
                  <option value="orta">Orta</option>
                  <option value="zor">Zor</option>
                </select>
                <select
                  className="select-dark"
                  value={allergenFilter}
                  onChange={(e) => setAllergenFilter(e.target.value)}
                  aria-label="Diyet ve alerjen filtresi"
                >
                  <option value="tumu">Alerjen / Diyet</option>
                  <option value="glutensiz">Glutensiz</option>
                  <option value="laktozsuz">Laktozsuz</option>
                  <option value="yumurtasiz">Yumurtasız</option>
                  <option value="kuruyemissiz">Kuruyemişsiz</option>
                </select>
                <select
                  className="select-dark"
                  value={methodFilter}
                  onChange={(e) => setMethodFilter(e.target.value)}
                  aria-label="Pişirme yöntemi filtresi"
                >
                  <option value="tumu">Tüm Yöntemler</option>
                  <option value="fırın">Fırın</option>
                  <option value="tava">Tava</option>
                  <option value="tencere">Tencere</option>
                  <option value="ızgara">Izgara</option>
                </select>
                <button className="btn btn-primary btn-sm" onClick={handleLuckyRecipe}>
                  Bana Bir Tarif Seç
                </button>
                <select
                  className="select-dark"
                  value={sortBy}
                  onChange={(e) => setSortBy(e.target.value)}
                  aria-label="Sıralama"
                >
                  <option value="popular">En Popüler</option>
                  <option value="time">En Hızlı</option>
                  <option value="calories">En Düşük Kalori</option>
                  <option value="protein">En Yüksek Protein</option>
                  <option value="title">A–Z İsim</option>
                </select>
                {activeFilterCount > 0 && (
                  <button className="btn btn-secondary btn-sm" onClick={resetAllFilters}>
                    Filtreleri Temizle ({activeFilterCount})
                  </button>
                )}
              </div>
            </div>

            <div className="category-strip" style={{ marginBottom: 24 }}>
              {window.CATEGORIES.map((cat) => (
                <button
                  key={cat.id}
                  className={`chip ${selectedCategory === cat.id ? 'active' : ''}`}
                  onClick={() => setSelectedCategory(cat.id)}
                >
                  <span>{cat.icon}</span>
                  <span>{cat.label}</span>
                </button>
              ))}
            </div>

            {pagedRecipes.length > 0 ? (
              <>
                <div className="recipes-grid">
                  {pagedRecipes.map((recipe) => (
                    <RecipeCard
                      key={recipe.id}
                      recipe={recipe}
                      isFav={favorites.includes(recipe.id)}
                      onToggleFav={toggleFav}
                      onOpen={openRecipeDetail}
                    />
                  ))}
                </div>

                {totalPages > 1 && (
                  <div style={{ display: 'flex', justifyContent: 'center', alignItems: 'center', gap: 14, marginTop: 34 }}>
                    <button
                      className="btn btn-secondary btn-sm"
                      disabled={page <= 1}
                      style={{ opacity: page <= 1 ? 0.45 : 1 }}
                      onClick={() => {
                        setPage((p) => Math.max(1, p - 1));
                        window.scrollTo({ top: 0, behavior: 'smooth' });
                      }}
                    >
                      ← Önceki
                    </button>
                    <span style={{ fontSize: '0.9rem', color: 'var(--text-secondary)' }}>
                      Sayfa <strong>{page}</strong> / {totalPages}
                    </span>
                    <button
                      className="btn btn-primary btn-sm"
                      disabled={page >= totalPages}
                      style={{ opacity: page >= totalPages ? 0.45 : 1 }}
                      onClick={() => {
                        setPage((p) => Math.min(totalPages, p + 1));
                        window.scrollTo({ top: 0, behavior: 'smooth' });
                      }}
                    >
                      Sonraki →
                    </button>
                  </div>
                )}
              </>
            ) : (
              <div className="empty-state">
                <h3 className="serif" style={{ fontSize: '1.5rem', marginBottom: 8 }}>
                  Aradığın tarif bulunamadı
                </h3>
                <p style={{ color: 'var(--text-muted)', marginBottom: 18 }}>
                  Filtreleri temizleyebilir veya AI Şef'ten sana özel bir tarif isteyebilirsin.
                </p>
                <button
                  className="btn btn-primary btn-sm"
                  onClick={() => {
                    setSearchQuery('');
                    setSelectedCategory('tumu');
                    setDifficultyFilter('tumu');
                  }}
                >
                  Filtreleri Sıfırla
                </button>
              </div>
            )}
          </section>
        )}

        {/* ==================== AI ŞEF SAYFASI ==================== */}
        {activePage === 'ai' && (
          <section className="section">
            <div className="section-header">
              <div>
                <span className="section-eyebrow">Yapay Zekâ</span>
                <h1 className="section-title">Kişisel AI Şefin</h1>
                <p className="section-subtitle">
                  Elindeki malzemeleri veya istediğin tadı yaz, sana özel tarifi anında üretelim.
                </p>
              </div>
            </div>
            <AIChefChat />
          </section>
        )}

        {/* ==================== HAFTALIK ÖĞÜN PLANLAYICI ==================== */}
        {activePage === 'planner' && (
          <MealPlannerPage
            plan={mealPlan}
            onRemove={(key) => {
              setMealPlan((prev) => {
                const next = { ...prev };
                delete next[key];
                return next;
              });
              showToast('Öğün plandan kaldırıldı');
            }}
            onOpenRecipe={setSelectedRecipe}
          />
        )}

        {/* ==================== ALIŞVERİŞ LİSTESİ ==================== */}
        {activePage === 'shopping' && (
          <ShoppingListPage
            items={shoppingList}
            onToggle={(id) =>
              setShoppingList((prev) =>
                prev.map((it) => (it.id === id ? { ...it, done: !it.done } : it))
              )
            }
            onRemove={(id) => setShoppingList((prev) => prev.filter((it) => it.id !== id))}
            onClearDone={() => setShoppingList((prev) => prev.filter((it) => !it.done))}
            onAddCustom={(name) =>
              setShoppingList((prev) => [
                { id: `${Date.now()}`, name, amount: '', done: false },
                ...prev,
              ])
            }
          />
        )}

        {/* ==================== FAVORİLER SAYFASI ==================== */}
        {activePage === 'favorites' && (
          <section className="section">
            <div className="section-header">
              <div>
                <span className="section-eyebrow">♥ Koleksiyonun</span>
                <h1 className="section-title">Favori Tariflerim</h1>
                <p className="section-subtitle">{favoriteRecipes.length} kayıtlı tarifin var.</p>
              </div>
            </div>

            {favoriteRecipes.length > 0 ? (
              <div className="recipes-grid">
                {favoriteRecipes.map((recipe) => (
                  <RecipeCard
                    key={recipe.id}
                    recipe={recipe}
                    isFav={true}
                    onToggleFav={toggleFav}
                    onOpen={openRecipeDetail}
                  />
                ))}
              </div>
            ) : (
              <div className="empty-state">
                <h3 className="serif" style={{ fontSize: '1.5rem', marginBottom: 8 }}>
                  Henüz favori tarifin yok
                </h3>
                <p style={{ color: 'var(--text-muted)', marginBottom: 18 }}>
                  Beğendiğin tariflerin üzerindeki kalp ikonuna tıklayarak buraya kaydedebilirsin.
                </p>
                <button className="btn btn-primary btn-sm" onClick={() => setActivePage('recipes')}>
                  Tarifleri Keşfet
                </button>
              </div>
            )}
          </section>
        )}
      </main>

      <footer className="footer">
        <div className="container footer-inner">
          <span>© 2026 {window.BRAND_CONFIG.name} — İsim ve logo daha sonra özelleştirilebilir.</span>
          <span>Modern • Açık &amp; Koyu Mod • {recipes.length.toLocaleString('tr-TR')} Gerçek Tarif</span>
        </div>
      </footer>

      {authOpen && (
        <AuthModal
          onClose={() => setAuthOpen(false)}
          onSuccess={(u) => {
            setUser(u);
            setAuthOpen(false);
            showToast(`Hoş geldin, ${u.name}!`);
          }}
        />
      )}

      {selectedRecipe && (
        <RecipeDetailModal
          recipe={selectedRecipe}
          isFav={favorites.includes(selectedRecipe.id)}
          note={recipeNotes[selectedRecipe.id]}
          onSaveNote={handleSaveNote}
          onShare={handleShareRecipe}
          onToggleFav={toggleFav}
          onAddToShopping={addIngredientsToShopping}
          onAddToPlan={addRecipeToPlan}
          onClose={() => setSelectedRecipe(null)}
        />
      )}

      {/* Mobil Alt Menü */}
      <nav className="mobile-bottom-nav" aria-label="Mobil navigasyon">
        <button className={`mobile-nav-btn ${activePage === 'home' ? 'active' : ''}`} onClick={() => setActivePage('home')}>
          <span>⌂</span><span>Ana</span>
        </button>
        <button className={`mobile-nav-btn ${activePage === 'recipes' ? 'active' : ''}`} onClick={() => setActivePage('recipes')}>
          <span>≡</span><span>Tarifler</span>
        </button>
        <button className={`mobile-nav-btn ${activePage === 'ai' ? 'active' : ''}`} onClick={() => setActivePage('ai')}>
          <span>✦</span><span>AI Şef</span>
        </button>
        <button className={`mobile-nav-btn ${activePage === 'planner' ? 'active' : ''}`} onClick={() => setActivePage('planner')}>
          <span>◫</span><span>Plan</span>
        </button>
        <button className={`mobile-nav-btn ${activePage === 'shopping' ? 'active' : ''}`} onClick={() => setActivePage('shopping')}>
          <span>✓</span><span>Liste</span>
        </button>
        <button className={`mobile-nav-btn ${activePage === 'favorites' ? 'active' : ''}`} onClick={() => setActivePage('favorites')}>
          <span>♡</span><span>Favori</span>
        </button>
      </nav>

      {toast && <div className="toast">✨ {toast}</div>}
    </div>
  );
}

const root = ReactDOM.createRoot(document.getElementById('root'));
root.render(<App />);
