import { Request, Response } from "express";
import { getSystemData } from "../services/systemDataService";
import AppError from "../errors/AppError";
import { verifyUserToken } from "../middlewares/verifyUserToken";

export const systemDataController = async (req: Request, res: Response) => {
  try {
    const token = req.headers.authorization?.split(" ")[1];

    if (!token) {
      return res.status(401).json({ error: "Token não informado" });
    }

    const user = await verifyUserToken(token);

    if (!user || user.profile !== "superadmin") {
      return res.status(401).json({ error: "Token inválido" });
    }

    const data = await getSystemData();

    return res.status(200).json(data);
  } catch (error) {
    if (error instanceof AppError) {
      return res.status(error.statusCode).json({ error: error.message });
    }
    console.error("Error fetching system data:", error);
    return res.status(500).json({ error: "Erro ao obter dados do sistema" });
  }
};