const express = require("express");
const {
  loginAdmin,
  resetAdminPassword,
} = require("../controllers/authAdminController");

const router = express.Router();

// @route   POST /api/auth/admin/login
// @desc    Login admin with email or phone & get token
// @access  Public
router.post("/login", loginAdmin);

// @route   POST /api/auth/admin/reset
// @desc    Reset password of admin with 
// @access  Public
router.patch("/reset", resetAdminPassword);

module.exports = router;
