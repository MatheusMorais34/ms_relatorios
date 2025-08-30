import { SendType } from "../controllers/sendType";
import prisma from "../utils/prismaClient";

interface Filtros {
  data_inicio?: Date;
  data_fim?: Date;
  status?: number;
  tenantId: number;
  pageNumber: number;
  perPage: number;
  paginate?: boolean;
}

export const getApiLogReportByTenantId = async (filtros: Filtros) => {
  let data_inicio;
  let data_fim;
  if (filtros.data_inicio) {
    data_inicio = new Date(
      Date.UTC(
        filtros.data_inicio.getUTCFullYear(),
        filtros.data_inicio.getUTCMonth(),
        filtros.data_inicio.getUTCDate(),
        0,
        0,
        0,
        0
      )
    );
  }

  if (filtros.data_fim) {
    data_fim = new Date(
      Date.UTC(
        filtros.data_fim.getUTCFullYear(),
        filtros.data_fim.getUTCMonth(),
        filtros.data_fim.getUTCDate(),
        23,
        59,
        59,
        999
      )
    );
  }

  const where: any = {};

  where.tenantId = filtros.tenantId;

  if (filtros.status) {
    where.statusCode = filtros.status;
  }

  if (data_inicio || data_fim) {
    where.createdAt = {};
    if (data_inicio) {
      where.createdAt.gte = data_inicio;
    }
    if (data_fim) {
      where.createdAt.lte = data_fim;
    }
  }

  if (filtros.paginate) {
    const skip = (filtros.pageNumber - 1) * filtros.perPage;
    const take = filtros.perPage;

    const apiLogs = await prisma.apiLog.findMany({
      where,
      orderBy: {
        id: "desc",
      },
      skip,
      take,
      include: {
        Tenants: true,
        Tickets: {
          include: {
            Users: true,
          },
        },
      },
    });

    const totalCount = await prisma.apiLog.count({ where });

    const formattedData = apiLogs.map((apiLog) => ({
      id: apiLog.id,
      tipo: SendType[apiLog.apiType as keyof typeof SendType] || apiLog.apiType,
      data: apiLog.createdAt,
      origem: apiLog.origin,
      status: apiLog.statusCode,
      resposta: apiLog.response,
      agente: apiLog.Tickets?.Users?.name || "",
      ticketId: apiLog.ticketId,
    }));

    return {
      data: formattedData,
      count: totalCount,
      hasMore: skip + take < formattedData.length,
    };
  } else {
    const apiLogs = await prisma.apiLog.findMany({
      where,
      orderBy: {
        id: "desc",
      },
      include: {
        Tenants: true,
        Tickets: {
          include: {
            Users: true,
          },
        },
      },
    });

    const formattedData = apiLogs.map((apiLog) => ({
      id: apiLog.id,
      tipo: SendType[apiLog.apiType as keyof typeof SendType] || apiLog.apiType,
      data: apiLog.createdAt,
      origem: apiLog.origin,
      status: apiLog.statusCode,
      resposta: apiLog.response,
      agente: apiLog.Tickets?.Users?.name || "",
      ticketId: apiLog.ticketId,
    }));

    return formattedData;
  }
};
