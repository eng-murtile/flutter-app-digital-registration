const IDRequest = require('../models/idRequestModel');

exports.createRequest = async (req, res) => {
    try {
        const requestData = {
            user_id: req.user.id,
            ...req.body
        };
        const requestId = await IDRequest.create(requestData);
        res.status(201).json({ message: 'ID Request submitted successfully', requestId });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: 'Server error' });
    }
};

exports.getUserRequests = async (req, res) => {
    try {
        const requests = await IDRequest.findByUserId(req.user.id);
        res.json(requests);
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: 'Server error' });
    }
};
