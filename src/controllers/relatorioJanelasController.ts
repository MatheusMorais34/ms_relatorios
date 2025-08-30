import { Request, Response } from "express";
import { z } from "zod";
import getRelatorioJanelas from "../services/relatorioJanelasService";
import { verifyUserToken } from "../middlewares/verifyUserToken";

const relatorioJanelasSchema = z.object({});

export const relatorioJanelasController = async (
  req: Request,
  res: Response
) => {
  try {
    // Validando os parâmetros da requisição
    const params = relatorioJanelasSchema.parse(req.query);

    const token = req.headers.authorization?.split(" ")[1];

    if (!token) {
      return res.status(401).json({ error: "Token não informado" });
    }

    const user = await verifyUserToken(token);

    if (!user) {
      return res.status(401).json({ error: "Token inválido" });
    }

    const data = await getRelatorioJanelas({
      tenantId: user.tenantId,
    });

    return res.status(200).json(data);
  } catch (error) {
    if (error instanceof z.ZodError) {
      return res.status(400).json({ error: error.errors });
    }
    console.error("Error fetching relatorio fechamento:", error);
    return res
      .status(500)
      .json({ error: "Erro ao obter relatório de fechamento" });
  }
};
