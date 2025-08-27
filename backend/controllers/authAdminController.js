const User = require("../models/User");

const generateToken = (id) => {
  return jwt.sign({ id }, process.env.JWT_SECRET, {
    expiresIn: "30d",
  });
};

const loginAdmin = async (req, res) => {
  try {
    const { email, password } = req.body;

    if (!email || !password) {
      return res.status(400).json({
        success: false,
        message: "Please provide all feilds",
      });
    }

    const admin = await User.findOne({ email: email.toLowerCase() });

    if (!admin || admin.role !== "admin") {
      return res.status(400).json({
        success: false,
        message: "Admin don't exist",
      });
    }

    admin.lastLoginAt = new Date();
    await admin.save();

    const token = generateToken(admin._id);

    res.status(200).json({
      success: true,
      token,
      admin: {
        id: admin._id,
        name: admin.name,
        email: admin.email,
        role: admin.role,
      },
    });
  } catch (error) {
    console.error("Login error:", error);
    res.status(500).json({
      success: false,
      message: "Server error during admin login",
    });
  }
};

const resetAdminPassword = async (req, res) => {
  try {
    const { email, password } = req.body;

    if (!email || !password) {
      return res.status(400).json({
        success: false,
        message: "Please provide all feilds",
      });
    }

    const admin = await User.findOne({ email: email.toLowerCase() });

    if (!admin || admin.role !== "admin") {
      return res.status(400).json({
        success: false,
        message: "Admin don't exisits",
      });
    }

    admin.lastLoginAt = new Date();
    admin.password = password;
    await admin.save();

    res.status(200).json({
      success: true,
      message: "Admin password updated sucessfully",
      admin: {
        id: admin._id,
        name: admin.name,
        email: admin.email,
        role: admin.role,
      },
    });
  } catch (error) {
    console.error("Login error:", error);
    res.status(500).json({
      success: false,
      message: "Server error during admin login",
    });
  }
};

module.exports = { loginAdmin, resetAdminPassword };
