import { Request, Response } from "express";
import { z } from "zod";
import AppError from "../errors/AppError";
import { verifyUserToken } from "../middlewares/verifyUserToken";
import DashboardRevendaService from "../services/dashboardRevendaService";

const dashboardSchema = z.object({
  data: z.preprocess((arg) => {
    if (typeof arg === "string" || arg instanceof Date) {
      return new Date(arg);
    }
    return arg;
  }, z.date().optional()),
  revendaId: z
    .array(z.string())
    .optional()
    .transform((val) => val ? val.map((v) => parseInt(v)) : []),
});

export const dashboardRevenda = async (req: any, res: Response) => {
  try {
    // Validando os parâmetros da requisição
    const params = dashboardSchema.parse(req.query);

    const user = req.user;

    const result = await DashboardRevendaService({
      data: params.data ? params.data : new Date(),
      revendaId: user.profile === "revenda" ? [user.revendaId] : params.revendaId,
    });

    return res.status(200).json(result);
  } catch (error) {
    if (error instanceof AppError) {
      return res.status(error.statusCode).json({ error: error.message });
    }
    console.error("Error fetching dashboard data:", error);
    return res.status(500).json({ error: "Erro ao obter dados do dashboard" });
  }
};
