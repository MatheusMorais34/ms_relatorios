import express from "express";
import {
  relatorioApiController,
  relatorioApiCsvController,
} from "../controllers/relatorioApiExternaController";

const router = express.Router();

router.get("/relatorio-api", (req, res) => {
  relatorioApiController(req, res);
});
router.get("/relatorio-api/export", (req, res) => {
  relatorioApiCsvController(req, res);
});

export default router;
