import prisma from "../utils/prismaClient";

interface Filtros {
  startDate?: Date;
  endDate?: Date;
  tenantId: number;
}
export const getApiDashStatus = async (filtros: Filtros) => {
  let startDate;
  let endDate;
  if (filtros.startDate) {
    startDate = new Date(
      Date.UTC(
        filtros.startDate.getUTCFullYear(),
        filtros.startDate.getUTCMonth(),
        filtros.startDate.getUTCDate(),
        0,
        0,
        0,
        0
      )
    );
  }

  if (filtros.endDate) {
    endDate = new Date(
      Date.UTC(
        filtros.endDate.getUTCFullYear(),
        filtros.endDate.getUTCMonth(),
        filtros.endDate.getUTCDate(),
        23,
        59,
        59,
        999
      )
    );
  }

  const where: any = {};

  if (startDate || endDate) {
    where.createdAt = {};
    if (startDate) {
      where.createdAt.gte = startDate;
    }
    if (endDate) {
      where.createdAt.lte = endDate;
    }
  }

  where.tenantId = filtros.tenantId;

  const apiLogs = await prisma.apiLog.findMany({
    where,
    include: {
      Tickets: true,
    },
  });

  const apiLogsGroupedByDate = apiLogs.reduce(
    (acc: { [key: string]: any }, log) => {
      const date = log.createdAt.toISOString().split("T")[0];
      if (!acc[date]) {
        acc[date] = {
          total: 0,
          totalSucesso: 0,
          totalErro: 0,
          totalAtendidos: 0,
          totalAguardando: 0,
        };
      }
      acc[date].total += 1;
      if (log.statusCode === 200) {
        acc[date].totalSucesso += 1;
      } else {
        acc[date].totalErro += 1;
      }
      if (log.Tickets && ["open", "closed"].includes(log.Tickets.status)) {
        acc[date].totalAtendidos += 1;
      }
      if (log.Tickets && log.Tickets.status === "pending") {
        acc[date].totalAguardando += 1;
      }
      return acc;
    },
    {}
  );

  return apiLogsGroupedByDate;
};
