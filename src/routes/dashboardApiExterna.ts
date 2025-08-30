import express from "express";
import {dashboardApiExternaController} from '../controllers/dashboardApiexterna'

const router = express.Router();

router.get("/dashboard-api-externa", (req, res) => {
  dashboardApiExternaController(req, res);
});

export default router;
