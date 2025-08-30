import express from "express";
import {
  startSessionController,
  endSessionController,
} from "../controllers/SessionController";

const router = express.Router();

router.post("/session/start", (req, res) => {
  startSessionController(req, res);
});
router.post("/session/end", (req, res) => {
  endSessionController(req, res);
});

export default router;
