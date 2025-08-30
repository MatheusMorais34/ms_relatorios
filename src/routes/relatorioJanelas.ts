import express from "express";
import { relatorioJanelasController } from "../controllers/relatorioJanelasController";

const router = express.Router();

router.get("/relatorio-janelas", (req, res) => {
  relatorioJanelasController(req, res);
});

export default router;
