import express from "express";
import {getTicketsReport } from '../controllers/TicketController'
import { relatorioTicketsCsvController } from "../controllers/TicketController";

const router = express.Router();

router.get("/relatorio-ticket", (req, res) => {
    getTicketsReport(req, res);
});


router.get("/export-tickets-csv", (req, res) => {
    relatorioTicketsCsvController(req, res);
});

export default router;
