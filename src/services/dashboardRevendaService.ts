import AppError from "../errors/AppError";
import prisma from "../utils/prismaClient";

interface Mensagem {
  data: Date;
  revendaId: number[];
}

export default async function DashboardRevendaService(params: Mensagem) {
  const data_inicio = new Date(
    Date.UTC(
      params.data.getUTCFullYear(),
      params.data.getUTCMonth(),
      params.data.getUTCDate(),
      0,
      0,
      0,
      0
    )
  );

  const data_fim = new Date(
    Date.UTC(
      params.data.getUTCFullYear(),
      params.data.getUTCMonth(),
      params.data.getUTCDate(),
      23,
      59,
      59,
      999
    )
  );

  // revenda
  const revenda = await prisma.revenda.findMany({
    where: {
      id: {
        in: params.revendaId,
      },
    },
    include: {
      Tenants: {
        select: {
          id: true,
          Users_Users_tenantIdToTenants: {
            select: {
              id: true,
            },
          },

          Whatsapps: {
            where: {
              status: "CONNECTED",
            },
            select: {
              id: true,
            },
          },
        },
      },
    },
  });
  if (!revenda) throw new AppError("REVENDA_NOT_FOUND", 404);
  //- Total de licenças contratadas.
  const totalLicencas = revenda.reduce(
    (acc, rev) => acc + (rev.maxTenants ?? 0),
    0
  );

  // - Total de instancias contratadas.
  const totalInstancias = revenda.reduce(
    (acc, rev) => acc + (rev.maxChannels ?? 0),
    0
  );

  // Total de clientes cadastrados
  const totalClientes = revenda.reduce(
    (acc, rev) => acc + rev.Tenants.length,
    0
  );

  // Total de usuários cadastrados
  const totalUsuarios = revenda.reduce((acc, rev) => {
    return (
      acc +
      rev.Tenants.reduce((accTenant, tenant) => {
        return accTenant + tenant.Users_Users_tenantIdToTenants.length;
      }, 0)
    );
  }, 0);

  // Total de canais cadastrados
  const canaisAtivos = revenda.reduce((acc, rev) => {
    return (
      acc +
      rev.Tenants.reduce((accTenant, tenant) => {
        return accTenant + tenant.Whatsapps.length;
      }, 0)
    );
  }, 0);

  // distribuição de canais
  const tenantIds = revenda.flatMap((rev) =>
    rev.Tenants.map((tenant) => tenant.id)
  );

  const distribuicaoCanais =
    tenantIds.length > 0
      ? await prisma.whatsapps.groupBy({
          by: ["type"],
          where: {
            tenantId: {
              in: tenantIds,
            },
          },
          _count: {
            id: true,
          },
        })
      : [];

  const mensagensEnviadas =
    tenantIds.length > 0
      ? await prisma.messages
          .groupBy({
            by: ["createdAt"],
            where: {
              status: "sended",
              createdAt: {
                gte: data_inicio,
                lte: data_fim,
              },
              tenantId: {
                in: tenantIds,
              },
            },
            _count: {
              _all: true,
            },
            orderBy: {
              createdAt: "asc",
            },
          })
          .then((results) =>
            results.map((result) => {
              const hour = new Date(result.createdAt);
              hour.setMinutes(0, 0, 0); // Set minutes, seconds, and milliseconds to 0
              return {
                hour,
                count: result._count._all,
              };
            })
          )
          .then((results) => {
            const groupedByHour = results.reduce(
              (acc: { [key: string]: number }, result) => {
                const hour = result.hour.toISOString();
                if (!acc[hour]) {
                  acc[hour] = 0;
                }
                acc[hour] += result.count;
                return acc;
              },
              {}
            );
            return Object.keys(groupedByHour).map((hour) => ({
              hour: new Date(hour),
              count: groupedByHour[hour],
            }));
          })
      : [];

  const mensagensPendentes =
    tenantIds.length > 0
      ? await prisma.messages
          .groupBy({
            by: ["createdAt"],
            where: {
              status: "pending",
              createdAt: {
                gte: data_inicio,
                lte: data_fim,
              },
              tenantId: {
                in: tenantIds,
              },
            },
            _count: {
              _all: true,
            },
            orderBy: {
              createdAt: "asc",
            },
          })
          .then((results) =>
            results.map((result) => {
              const hour = new Date(result.createdAt);
              hour.setMinutes(0, 0, 0); // Set minutes, seconds, and milliseconds to 0
              return {
                hour,
                count: result._count._all,
              };
            })
          )
          .then((results) => {
            const groupedByHour = results.reduce(
              (acc: { [key: string]: number }, result) => {
                const hour = result.hour.toISOString();
                if (!acc[hour]) {
                  acc[hour] = 0;
                }
                acc[hour] += result.count;
                return acc;
              },
              {}
            );
            return Object.keys(groupedByHour).map((hour) => ({
              hour: new Date(hour),
              count: groupedByHour[hour],
            }));
          })
      : [];

  return {
    totalLicencas,
    totalInstancias,
    totalClientes,
    totalUsuarios,
    canaisAtivos,
    mensagensEnviadasTotal: mensagensEnviadas.reduce(
      (acc: number, row: any) => acc + Number(row.count),
      0
    ),
    mensagensPendentesTotal: mensagensPendentes.reduce(
      (acc: number, row: any) => acc + Number(row.count),
      0
    ),
    mensagensEnviadas: mensagensEnviadas.map((row: any) => ({
      hour: new Date(row.hour).toLocaleTimeString("pt-Br", { hour12: false }),
      count: Number(row.count),
    })),
    mensagensPendentes: mensagensPendentes.map((row: any) => ({
      hour: new Date(row.hour).toLocaleTimeString("pt-Br", { hour12: false }),
      count: Number(row.count),
    })),
    canaisDistribuidos: distribuicaoCanais.map((row: any) => ({
      type: row.type,
      count: row._count.id,
    })),
  };
}
