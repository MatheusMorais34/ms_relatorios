import express from "express";
import { systemDataController } from "../controllers/systemDataController";

const router = express.Router();

router.get("/system-data", (req, res) => {
  systemDataController(req, res);
});

export default router;
