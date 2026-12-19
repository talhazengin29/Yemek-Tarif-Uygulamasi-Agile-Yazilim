const root = new URL('../', import.meta.url);
export const pages = {
  home: 'index.html', recipes: 'pages/recipes.html', detail: 'pages/recipe-detail.html',
  recommendations: 'pages/recommendations.html', preferences: 'pages/preference-form.html',
  login: 'pages/login.html', register: 'pages/register.html', profile: 'pages/profile.html',
  tracker: 'pages/calorie-tracker.html', history: 'pages/meal-history.html',
  favorites: 'pages/favorites.html', assistant: 'pages/assistant.html', market: 'pages/market.html'
};
export function href(page, params = {}) {
  const url = new URL(pages[page] || pages.home, root);
  Object.entries(params).forEach(([key, value]) => {
    if (value !== undefined && value !== null && value !== '') url.searchParams.set(key, value);
  });
  return url.href;
}
export function go(page, params) { location.href = href(page, params); }
export function params() { return Object.fromEntries(new URLSearchParams(location.search)); }

