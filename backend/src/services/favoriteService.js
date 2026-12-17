const db = require('../config/db');

const favoriteService = {
  async getFavoritesByUser(requestUserId, targetUserId) {
    if (Number(requestUserId) !== Number(targetUserId)) {
      const err = new Error('Baska bir kullanicinin favorilerini goremezsiniz.');
      err.statusCode = 403;
      throw err;
    }

    const [rows] = await db.execute(
      `SELECT f.id, f.recipe_id, r.title, r.calories_per_serving, r.category, f.created_at
       FROM favorites f
       INNER JOIN recipes r ON f.recipe_id = r.id
       WHERE f.user_id = ?
       ORDER BY f.created_at DESC`,
      [targetUserId]
    );
    return rows;
  },

  async addFavorite(userId, recipeId) {
    await db.execute(
      'INSERT IGNORE INTO favorites (user_id, recipe_id) VALUES (?, ?)',
      [userId, recipeId]
    );
    return { message: 'Tarif favorilere eklendi.', recipe_id: Number(recipeId) };
  },

  async removeFavorite(userId, recipeId) {
    const [result] = await db.execute(
      'DELETE FROM favorites WHERE user_id = ? AND recipe_id = ?',
      [userId, recipeId]
    );
    return { deleted: result.affectedRows > 0, recipe_id: Number(recipeId) };
  }
};

module.exports = favoriteService;