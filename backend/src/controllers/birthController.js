const BirthRecord = require('../models/birthModel');

exports.createRecord = async (req, res) => {
    try {
        const recordData = {
            user_id: req.user.id,
            ...req.body
        };
        const recordId = await BirthRecord.create(recordData);
        res.status(201).json({ message: 'Birth record created successfully', recordId });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: 'Server error' });
    }
};

exports.getUserRecords = async (req, res) => {
    try {
        const records = await BirthRecord.findByUserId(req.user.id);
        res.json(records);
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: 'Server error' });
    }
};

exports.getAllRecords = async (req, res) => {
    try {
        // Admin only check could go here
        const records = await BirthRecord.findAll();
        res.json(records);
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: 'Server error' });
    }
};
