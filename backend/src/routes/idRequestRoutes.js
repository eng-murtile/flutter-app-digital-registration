const express = require('express');
const router = express.Router();
const idRequestController = require('../controllers/idRequestController');
const auth = require('../middleware/authMiddleware');

router.post('/', auth, idRequestController.createRequest);
router.get('/my-requests', auth, idRequestController.getUserRequests);

module.exports = router;
