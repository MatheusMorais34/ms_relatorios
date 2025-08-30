import jwt from "jsonwebtoken";
import authConfig from "../config/auth";
import AppError from "../errors/AppError";
import prisma from "../utils/prismaClient";
import { NextFunction, Response } from "express";

interface TokenPayload {
  id: number;
  profile: string;
  iat: number;
  exp: number;
}

export const verifyUserProfile = (allowedProfiles: string[]) => {
  return async (req: any, res: Response, next: NextFunction) => {
    const authHeader = req.headers.authorization;

    if (!authHeader) {
      return next(new AppError("JWT token is missing", 401));
    }

    const [, token] = authHeader.split(" ");
    try {
      const decoded = jwt.verify(token, authConfig.secret) as TokenPayload;
      console.log(decoded);
      const user = await prisma.users.findUnique({
        where: { id: decoded.id },
        include: {
          Tenants_Users_tenantIdToTenants: { select: { revendaId: true } },
        },
      });

      if (!user) {
        return next(new AppError("ERR_USER_NOT_FOUND", 404));
      }

      if (!allowedProfiles.includes(user.profile)) {
        return next(new AppError("ERR_USER_NOT_AUTHORIZED", 403));
      }
      if(user.profile === "revenda" && !user.Tenants_Users_tenantIdToTenants.revendaId){
        return next(new AppError("ERR_USER_NOT_AUTHORIZED", 403));
      }

      req.user = {
        id: user.id,
        profile: user.profile,
        tenantId: user.tenantId,
        revendaId: user.Tenants_Users_tenantIdToTenants.revendaId,
      };
      return next();
    } catch (error) {
      return next(new AppError("Invalid JWT token", 401));
    }
  };
};
