import { Request, Response } from "express";
import { startSession, endSession } from "../services/SessionService";
import { verifyUserToken } from "../middlewares/verifyUserToken";

export const startSessionController = async (req: Request, res: Response) => {
  try {
    const token = req.headers.authorization?.split(" ")[1];

    if (!token) {
      return res.status(401).json({ error: "Token não informado" });
    }

    const user = await verifyUserToken(token);

    if (!user) {
      return res.status(401).json({ error: "Token inválido" });
    }

    const newSession = await startSession(user.id);
    res.status(201).json(newSession);
  } catch (error) {
    res.status(500).json({ error: "Erro ao iniciar sessão" });
  }
};

export const endSessionController = async (req: Request, res: Response) => {
  try {
    const token = req.headers.authorization?.split(" ")[1];

    if (!token) {
      return res.status(401).json({ error: "Token não informado" });
    }

    const user = await verifyUserToken(token);

    if (!user) {
      return res.status(401).json({ error: "Token inválido" });
    }

    const closedSession = await endSession(user.id);
    res.status(200).json(closedSession);
  } catch (error) {
    res.status(500).json({ error: "Erro ao finalizar sessão" });
  }
};
