import express from "express";
import {
  relatorioContatosController,
  relatorioContatosCsvController,
} from "../controllers/relatorioContatosController";

const router = express.Router();

router.get("/relatorio-contatos", (req, res) => {
  relatorioContatosController(req, res);
});

router.get("/relatorio-contatos/export", (req, res) => {
  relatorioContatosCsvController(req, res);
});

export default router;
