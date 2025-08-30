import express from "express";
import {
  relatorioAgentesController,
  relatorioAgentesCsvController,
} from "../controllers/relatorioAgentesController";

const router = express.Router();

router.get("/relatorio-agentes", (req, res) => {
  relatorioAgentesController(req, res);
});
router.get("/relatorio-agentes/export", (req, res) => {
  relatorioAgentesCsvController(req, res);
});

export default router;
