import { Request, Response } from "express";
import deleteUserHistoryService from "../services/deleteUserHistoryService";
import { verifyUserToken } from "../middlewares/verifyUserToken";
import AppError from "../errors/AppError";

export const deleteUserController = async (req: Request, res: Response) => {
  try {
    const token = req.headers.authorization?.split(" ")[1];

    if (!token) {
      return res.status(401).json({ error: "Token não informado" });
    }

    const user = await verifyUserToken(token);

    if (!user) {
      return res.status(401).json({ error: "Token inválido" });
    }

    const { id } = req.params;

    if (!id) {
      throw new AppError("ID não informado", 400);
    }

    const result = await deleteUserHistoryService({ id: Number(id), user });

    return res.status(200).json({ message: result });
  } catch (error) {
    if (error instanceof AppError) {
      return res.status(error.statusCode).json({ error: error.message });
    }
    console.error("Error deleting user:", error);
    return res.status(500).json({ error: "Erro ao deletar usuário" });
  }
};
