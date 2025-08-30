import { Request, Response } from "express";
import { z } from "zod";
import { verifyUserToken } from "../middlewares/verifyUserToken";
import { getApiDashStatus } from "../services/dashboardApiService";

const relatorioApiSchema = z.object({
  startDate: z
    .string()
    .optional()
    .refine((val) => !val || !isNaN(Date.parse(val)), {
      message: "Data de início inválida",
    })
    .transform((val) => (val ? new Date(val) : undefined)),
  endDate: z
    .string()
    .optional()
    .refine((val) => !val || !isNaN(Date.parse(val)), {
      message: "Data de fim inválida",
    })
    .transform((val) => (val ? new Date(val) : undefined)),
});

export const dashboardApiExternaController = async (
  req: Request,
  res: Response
) => {
  try {
    // Validando os parâmetros da requisição
    const params = relatorioApiSchema.parse(req.query);

    const token = req.headers.authorization?.split(" ")[1];

    if (!token) {
      return res.status(401).json({ error: "Token não informado" });
    }

    const user = await verifyUserToken(token);

    if (!user) {
      return res.status(401).json({ error: "Token inválido" });
    }

    const data = {
      ...params,
      tenantId: user.tenantId,
    };

    const dashdata = await getApiDashStatus(data);

    res.json(dashdata);
  } catch (error) {
    if (error instanceof z.ZodError) {
      return res.status(400).json({ error: error.errors });
    }
    res.status(500).json({ error: "Erro ao obter relatório de APIs" });
  }
};
