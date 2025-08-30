import express from "express";
import { dashboardController } from "../controllers/dashboardMensagens";
import { dashboardRevenda } from "../controllers/dashboardRevenda";
import { verifyUserProfile } from "../middlewares/authMiddleware";

const router = express.Router();

router.get("/messages", verifyUserProfile(["superadmin"]), (req, res) => {
  dashboardController(req, res);
});

router.get(
  "/revenda",
  verifyUserProfile(["superadmin", "revenda"]),
  (req, res) => {
    dashboardRevenda(req, res);
  }
);

export default router;
