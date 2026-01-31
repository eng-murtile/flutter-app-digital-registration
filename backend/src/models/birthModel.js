const db = require('../config/db');

class BirthRecord {
    static async create(data) {
        const { user_id, child_full_name, date_of_birth, place_of_birth, gender, parent_names } = data;
        const [result] = await db.execute(
            'INSERT INTO birth_records (user_id, child_full_name, date_of_birth, place_of_birth, gender, parent_names) VALUES (?, ?, ?, ?, ?, ?)',
            [user_id, child_full_name, date_of_birth, place_of_birth, gender, parent_names]
        );
        return result.insertId;
    }

    static async findByUserId(userId) {
        const [rows] = await db.execute('SELECT * FROM birth_records WHERE user_id = ? ORDER BY created_at DESC', [userId]);
        return rows;
    }

    static async findAll() {
        const [rows] = await db.execute('SELECT * FROM birth_records ORDER BY created_at DESC');
        return rows;
    }

    static async findById(id) {
        const [rows] = await db.execute('SELECT * FROM birth_records WHERE id = ?', [id]);
        return rows[0];
    }

    static async updateStatus(id, status) {
        await db.execute('UPDATE birth_records SET status = ? WHERE id = ?', [status, id]);
    }
}

module.exports = BirthRecord;
