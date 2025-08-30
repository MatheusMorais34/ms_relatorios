import prisma from "../utils/prismaClient";

export const startSession = async (userId: number) => {
  const now = new Date().toISOString();

  await prisma.userSessions.updateMany({
    where: { userId, logoutAt: null },
    data: { logoutAt: now },
  });

  // Cria uma nova sessão
  await prisma.userSessions.create({
    data: {
      userId,
      loginAt: now,
    },
  });

  return "Sessão iniciada";
};

export const endSession = async (userId: number) => {
  const now = new Date().toISOString();

  // Fecha a sessão aberta do usuário
  await prisma.userSessions.updateMany({
    where: {
      userId,
      logoutAt: null,
    },
    data: {
      logoutAt: now,
    },
  });

  return "Sessão finalizada";
};
