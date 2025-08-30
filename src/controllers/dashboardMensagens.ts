import { Request, Response } from "express";
import getMensagensDashboard from "../services/mensagensdashboardService";
import { z } from "zod";
import AppError from "../errors/AppError";
import { verifyUserToken } from "../middlewares/verifyUserToken";

const dashboardSchema = z.object({
  data: z.date().optional(),
});

export const dashboardController = async (req: Request, res: Response) => {
  try {
    // Validando os parâmetros da requisição
    const params = dashboardSchema.parse(req.query);

    const token = req.headers.authorization?.split(" ")[1];

    if (!token) {
      return res.status(401).json({ error: "Token não informado" });
    }

    const user = await verifyUserToken(token);

    if (!user || (user.profile !== "superadmin" && user.profile !== "revenda")) {
      return res.status(401).json({ error: "Token inválido" });
    }
    const result = await getMensagensDashboard({
      data: params.data ? params.data : new Date(),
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
