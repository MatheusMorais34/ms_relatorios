import prisma from "../utils/prismaClient";

interface RelatorioJanelasParams {
  tenantId: number;
}

interface Mensagem {
  id: string;
  contactId: number;
  createdAt: Date;
  status: string;
}

interface Janela {
  inicio: Date;
  fim: Date;
  mensagens: Mensagem[];
}

export default async function getRelatorioJanelas(
  params: RelatorioJanelasParams
) {
  const { tenantId } = params;

  const whatsapp = await prisma.whatsapps.findMany({
    where: {
      tenantId,
      type: "waba",
    },
    include: {
      Tickets: {
        where: {
          Messages: {
            some: {
              sendType: "templates",
            },
          },
        },
        include: {
          Messages: {
            orderBy: {
              createdAt: "asc",
            },
            where: {
              status: {
                in: ["sended"],
              },
              sendType: "templates",
            },
          },
        },
      },
    },
  });

  return whatsapp;
}
