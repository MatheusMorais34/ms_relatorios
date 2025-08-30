import prisma from "../utils/prismaClient";

interface Mensagem {
  data: Date;
}

export default async function getMensagensDashboard(params: Mensagem) {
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

  // total de clientes
  const totalClientes = await prisma.tenants.count();

  // usuarios ativos
  const usuariosAtivos = await prisma.users.count();

  // mensagens recebidas
  const mensagensRecebidas = await prisma.messages.count({
    where: {
      status: "received",
      createdAt: {
        gte: data_inicio,
        lte: data_fim,
      },
    },
  });

  // mensagens por hora (enviadas)
  const mensagensEnviadas = (await prisma.$queryRaw`
    SELECT
      DATE_TRUNC('hour', "createdAt") AS hour,
      COUNT(*) AS count
    FROM
      "public"."Messages"
    WHERE
      status = 'sended' AND
      "createdAt" >= ${data_inicio} AND
      "createdAt" <= ${data_fim}
    GROUP BY
      hour
    ORDER BY
      hour ASC;
  `) as any;

  // mensagens por hora (pendentes)
  const mensagensPendentes = (await prisma.$queryRaw`
    SELECT
      DATE_TRUNC('hour', "createdAt") AS hour,
      COUNT(*) AS count
    FROM
      "public"."Messages"
    WHERE
      status = 'pending' AND
      "createdAt" >= ${data_inicio} AND
      "createdAt" <= ${data_fim}
    GROUP BY
      hour
    ORDER BY
      hour ASC;
  `) as any;

  // distribuição de canais
  const canaisDistribuidos = (await prisma.$queryRaw`
    SELECT
      "type",
      COUNT(*) AS count
    FROM
      "public"."Whatsapps"
    GROUP BY
      "type";
  `) as any;

  // canais ativos
  const canaisAtivos = (await prisma.$queryRaw`
    SELECT
      COUNT(*)
    FROM
      "public"."Whatsapps"
    WHERE
      status = 'CONNECTED';
  `) as any;

  return {
    totalClientes,
    usuariosAtivos,
    mensagensRecebidasTotal: mensagensRecebidas,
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
    canaisDistribuidos: canaisDistribuidos.map((row: any) => ({
      type: row.type,
      count: Number(row.count),
    })),
    canaisAtivos: Number(canaisAtivos[0].count),
  };
}
