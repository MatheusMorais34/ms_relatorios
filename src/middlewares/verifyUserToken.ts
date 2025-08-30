import jwt from "jsonwebtoken";
import authConfig from "../config/auth";
import AppError from "../errors/AppError";
import prisma from "../utils/prismaClient";

interface TokenPayload {
  id: number;
  profile: string;
  iat: number;
  exp: number;
}

export const verifyUserToken = async (token: string) => {
  try {
    const decoded = jwt.verify(token, authConfig.secret) as TokenPayload;
    const user = await prisma.users.findUnique({
      where: { id: decoded.id },
    });

    if (!user) {
      throw new AppError("ERR_USER_NOT_FOUND", 404);
    }

    return user;
  } catch (error) {
    return false;
  }
};
