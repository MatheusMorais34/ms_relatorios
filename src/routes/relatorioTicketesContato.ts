import express from "express";
import {relatorioDetalhado } from '../controllers/relatorioTicketsContatoController'
import { relatorioDetalhadoCsvController } from '../controllers/relatorioTicketsContatoController'

const router = express.Router();

router.get("/relatorio-detalhado", (req, res) => {
    relatorioDetalhado(req, res);
});

router.get("/export-relatorio-detalhado-csv", (req, res) => {
    relatorioDetalhadoCsvController(req, res);
});

export default router;
