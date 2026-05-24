const express = require("express");
const { verifyToken } = require("../middlewares/verifyToken");
const router = express.Router();
const controller = require("../controller/contract.controller");

router.post("/auto", controller.autoCreate);
router.get("/public/verify/:id", controller.publicVerify);
router.get("/Explorer/:id", controller.getExplorer);

router.get("/contract", verifyToken, controller.getContract);
router.post("/verify/:id", verifyToken, controller.verify);

module.exports = router;
