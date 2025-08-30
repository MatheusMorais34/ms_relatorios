import { Users } from "@prisma/client";
import AppError from "../errors/AppError";
import prisma from "../utils/prismaClient";

interface DeletUserHystoryServiceI {
  id: number;
  user: Users;
}

const deleteUserHistoryService = async (params: DeletUserHystoryServiceI) => {
  const user = await prisma.users.findUnique({
    where: {
      id: params.id,
    },
  });

  if (!user) {
    throw new AppError("USER_NOT_FOUND", 404);
  }

  if (
    params.user.profile !== "superadmin" &&
    params.user.tenantId !== user.tenantId
  ) {
    throw new AppError("PERMISSION_DENIED", 401);
  }

  const existingDeletedUser = await prisma.deletedUsers.findFirst({
    where: {
      userId: user.id,
    },
  });

  if (existingDeletedUser) {
    await prisma.deletedUsers.updateMany({
      where: {
        userId: user.id,
      },
      data: {
        name: user.name,
        email: user.email,
        tenantId: user.tenantId,
        createdAt: user.createdAt,
        deletedAt: new Date(),
        lastLogin: user.lastLogin,
        lastLogout: user.lastLogout,
      },
    });
  } else {
    await prisma.deletedUsers.create({
      data: {
        name: user.name,
        email: user.email,
        tenantId: user.tenantId,
        userId: user.id,
        createdAt: user.createdAt,
        deletedAt: new Date(),
        lastLogin: user.lastLogin,
        lastLogout: user.lastLogout,
      },
    });
  }

  await prisma.users.delete({
    where: {
      id: params.id,
    },
  });

  return "Usuário deletado com sucesso";
};

export default deleteUserHistoryService;