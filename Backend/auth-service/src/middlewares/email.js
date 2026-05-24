const nodemailer = require("nodemailer");
require("dotenv").config();

const transporter = nodemailer.createTransport({
  service: "gmail",
  auth: {
    user: process.env.MAIL_USER,
    pass: process.env.MAIL_PASS,
  },
});

exports.sendAdminAccountEmail = async (email, password, email_user) => {
  await transporter.sendMail({
    from: `"Store System" <${process.env.MAIL_USER}>`,
    to: email,
    subject: "Your Store Admin Account",
    html: `
        <h2>Store Admin Account</h2>
  
        <p>Your account has been created.</p>
  
        <p><b>Email:</b> ${email_user}</p>
        <p><b>Password:</b> ${password}</p>
  
        <p>Please login and change your password.</p>
      `,
  });
};
