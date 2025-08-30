import express from "express";
import { deleteUserController } from "../controllers/deleteUserHistoryController";

const router = express.Router();

router.delete("/users/:id", (req, res) => {
  deleteUserController(req, res);
});

export default router;
