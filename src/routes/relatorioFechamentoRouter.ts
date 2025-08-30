import express from "express";
import {
  relatorioFechamentoController,
  exportRelatorioFechamentoController,
} from "../controllers/relatorioFechamentoController";
import { verifyUserProfile } from "../middlewares/authMiddleware";

const router = express.Router();

router.get(
  "/relatorio-fechamento",
  verifyUserProfile(["superadmin", "revenda"]),
  (req, res) => {
    relatorioFechamentoController(req, res);
  }
);

router.get(
  "/relatorio-fechamento/export",
  verifyUserProfile(["superadmin", "revenda"]),

  (req, res) => {
    exportRelatorioFechamentoController(req, res);
  }
);

export default router;
