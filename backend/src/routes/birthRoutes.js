const express = require('express');
const router = express.Router();
const birthController = require('../controllers/birthController');
const auth = require('../middleware/authMiddleware');

router.post('/', auth, birthController.createRecord);
router.get('/my-records', auth, birthController.getUserRecords);
router.get('/', auth, birthController.getAllRecords); // For admin or general list

module.exports = router;
