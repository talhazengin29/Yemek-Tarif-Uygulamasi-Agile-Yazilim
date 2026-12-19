const db = require('../config/db');

const ALLOWED_MEAL_TYPES = ['kahvalti', 'ogle', 'aksam', 'ara_ogun'];

const mealHistoryService = {
  async addMealRecord(userId, { recipe_id, meal_type, servings = 1, consumed_at }) {
    if (!ALLOWED_MEAL_TYPES.includes(meal_type)) {
      const err = new Error(`Gecersiz ogun turu. Izin verilenler: ${ALLOWED_MEAL_TYPES.join(', ')}`);
      err.statusCode = 400;
      throw err;
    }
    if (servings <= 0) {
      const err = new Error('Porsiyon sayisi 0 dan buyuk olmalidir.');
      err.statusCode = 400;
      throw err;
    }

    const [recipes] = await db.execute(
      'SELECT calories_per_serving FROM recipes WHERE id = ?',
      [recipe_id]
    );
    if (recipes.length === 0) {
      const err = new Error('Tarif bulunamadi.');
      err.statusCode = 404;
      throw err;
    }

    const totalCalories = Number((recipes[0].calories_per_serving * servings).toFixed(2));
    const dateValue = consumed_at || new Date().toISOString().slice(0, 10);

    const [result] = await db.execute(
      `INSERT INTO meal_records (user_id, recipe_id, meal_type, servings, total_calories, consumed_at)
       VALUES (?, ?, ?, ?, ?, ?)`,
      [userId, recipe_id, meal_type, servings, totalCalories, dateValue]
    );
    return { id: result.insertId, total_calories: totalCalories, consumed_at: dateValue };
  },

  async getMealHistory(requestUserId, targetUserId, date) {
    if (Number(requestUserId) !== Number(targetUserId)) {
      const err = new Error('Baska bir kullanicinin ogun gecmisini goremezsiniz.');
      err.statusCode = 403;
      throw err;
    }

    let query = `
      SELECT m.id, m.recipe_id, r.title, m.meal_type, m.servings, m.total_calories, m.consumed_at
      FROM meal_records m
      INNER JOIN recipes r ON m.recipe_id = r.id
      WHERE m.user_id = ?`;
    const params = [targetUserId];

    if (date) {
      query += ' AND DATE(m.consumed_at) = ?';
      params.push(date);
    }

    query += ' ORDER BY m.consumed_at DESC, m.id DESC';
    const [rows] = await db.execute(query, params);
    return rows;
  },

  async updateMealRecord(userId, recordId, { meal_type, servings }) {
    const [existing] = await db.execute(
      'SELECT * FROM meal_records WHERE id = ? AND user_id = ?',
      [recordId, userId]
    );
    if (existing.length === 0) {
      const err = new Error('Ogun kaydi bulunamadi veya erisim yetkiniz yok.');
      err.statusCode = 404;
      throw err;
    }

    const newServings = servings !== undefined ? Number(servings) : existing[0].servings;
    const newMealType = meal_type || existing[0].meal_type;

    const [recipes] = await db.execute(
      'SELECT calories_per_serving FROM recipes WHERE id = ?',
      [existing[0].recipe_id]
    );
    const updatedCalories = Number((recipes[0].calories_per_serving * newServings).toFixed(2));

    await db.execute(
      'UPDATE meal_records SET meal_type = ?, servings = ?, total_calories = ? WHERE id = ? AND user_id = ?',
      [newMealType, newServings, updatedCalories, recordId, userId]
    );
    return { id: Number(recordId), meal_type: newMealType, servings: newServings, total_calories: updatedCalories };
  },

  async deleteMealRecord(userId, recordId) {
    const [result] = await db.execute(
      'DELETE FROM meal_records WHERE id = ? AND user_id = ?',
      [recordId, userId]
    );
    return { deleted: result.affectedRows > 0, id: Number(recordId) };
  }
};

module.exports = mealHistoryService;