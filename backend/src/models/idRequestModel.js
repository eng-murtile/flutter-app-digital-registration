const db = require('../config/db');

class IDRequest {
    static async create(data) {
        const { user_id, full_name, date_of_birth, gender, phone_number, photo_url } = data;
        const [result] = await db.execute(
            'INSERT INTO id_requests (user_id, full_name, date_of_birth, gender, phone_number, photo_url) VALUES (?, ?, ?, ?, ?, ?)',
            [user_id, full_name, date_of_birth, gender, phone_number, photo_url]
        );
        return result.insertId;
    }

    static async findByUserId(userId) {
        const [rows] = await db.execute('SELECT * FROM id_requests WHERE user_id = ? ORDER BY created_at DESC', [userId]);
        return rows;
    }

    static async findAll() {
        const [rows] = await db.execute('SELECT * FROM id_requests ORDER BY created_at DESC');
        return rows;
    }
}

module.exports = IDRequest;
