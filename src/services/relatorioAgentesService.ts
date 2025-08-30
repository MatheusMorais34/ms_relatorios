import prisma from "../utils/prismaClient";
import { format } from "@fast-csv/format";

interface RelatorioAgentesParams {
  data: Date;
  tenantId: number;
  userIds?: number[];
  filtroAgentes: "todos" | "ativos" | "inativos";
}

export const getRelatorioAgentes = async (params: RelatorioAgentesParams) => {
  const { data, tenantId, userIds, filtroAgentes } = params;

  const data_inicio = new Date(
    Date.UTC(
      data.getUTCFullYear(),
      data.getUTCMonth(),
      data.getUTCDate(),
      0,
      0,
      0,
      0
    )
  );
  const data_fim = new Date(
    Date.UTC(
      data.getUTCFullYear(),
      data.getUTCMonth(),
      data.getUTCDate(),
      23,
      59,
      59,
      999
    )
  );

  const users = await prisma.users.findMany({
    where: {
      tenantId,
      id: userIds ? { in: userIds } : undefined,
    },
    select: {
      id: true,
      name: true,
      email: true,
      Tickets: {
        where: {
          createdAt: {
            gte: data_inicio,
            lte: data_fim,
          },
        },
        select: {
          id: true,
          status: true,
          startedAttendanceAt: true,
          closedAt: true,
          createdAt: true,
        },
      },
      UserSessions: {
        where: {
          loginAt: {
            gte: data_inicio,
            lte: data_fim,
          },
        },
        select: {
          loginAt: true,
          logoutAt: true,
        },
      },
    },
  });

  const deletedUsers = await prisma.deletedUsers.findMany({
    where: {
      tenantId,
      userId: userIds ? { in: userIds } : undefined,
    },
    select: {
      id: true,
      name: true,
      email: true,
    },
  });

  const usersDeleted = await Promise.all(
    deletedUsers.map(async (user) => {
      const sessions = await prisma.userSessions.findMany({
        where: {
          userId: user.id,
          loginAt: {
            gte: data_inicio,
            lte: data_fim,
          },
        },
        select: {
          loginAt: true,
          logoutAt: true,
        },
      });

      const tickets = await prisma.tickets.findMany({
        where: {
          userId: user.id,
          createdAt: {
            gte: data_inicio,
            lte: data_fim,
          },
        },
        select: {
          id: true,
          status: true,
          startedAttendanceAt: true,
          closedAt: true,
          createdAt: true,
        },
      });

      return {
        id: user.id,
        name: user.name,
        email: user.email,
        Tickets: tickets,
        UserSessions: sessions,
      };
    })
  );

  const allUsers =
    filtroAgentes === "todos"
      ? [...users, ...usersDeleted]
      : filtroAgentes === "ativos"
      ? users
      : usersDeleted;

  const formattedUsers = allUsers.map((user) => {
    const tickets = user.Tickets;

    const qtd_por_usuario = tickets.length;

    const ticketsTMA = tickets.filter((ticket) => ticket.closedAt);
    const ticketsTME = tickets.filter((ticket) => ticket.startedAttendanceAt);

    const avgTMA =
      ticketsTMA.reduce((acc, ticket) => {
        const criação = ticket.createdAt.getTime();
        const fechamento = ticket.closedAt ? Number(ticket.closedAt) : criação;
        const diferença = fechamento - criação;
        return acc + diferença;
      }, 0) / ticketsTMA.length;

    const avgTME =
      ticketsTME.reduce((acc, ticket) => {
        const criação = ticket.createdAt.getTime();
        const inicio = ticket.startedAttendanceAt
          ? Number(ticket.startedAttendanceAt)
          : criação;
        const diferença = inicio - criação;
        return acc + diferença;
      }, 0) / ticketsTME.length;

    const formatTime = (ms: number) => {
      if (isNaN(ms) || ms < 0) return "00:00:00";
      const seconds = Math.floor((ms / 1000) % 60);
      const minutes = Math.floor((ms / (1000 * 60)) % 60);
      const hours = Math.floor((ms / (1000 * 60 * 60)) % 24);
      return `${String(hours).padStart(2, "0")}:${String(minutes).padStart(
        2,
        "0"
      )}:${String(seconds).padStart(2, "0")}`;
    };

    const getTempoLogado = (session: {
      loginAt: Date;
      logoutAt: Date | null;
    }) => {
      const login = session.loginAt.getTime();
      const logout = session.logoutAt
        ? session.logoutAt.getTime()
        : new Date().getTime();
      return formatTime(logout - login);
    };

    const getTempoLogadoTotal = (
      sessions: {
        loginAt: Date;
        logoutAt: Date | null;
      }[]
    ) => {
      const data = sessions.reduce((acc, session) => {
        const login = session.loginAt.getTime();
        const logout = session.logoutAt
          ? session.logoutAt.getTime()
          : new Date().getTime();
        return acc + (logout - login);
      }, 0);

      return formatTime(data);
    };

    return {
      id: user.id,
      name: user.name,
      email: user.email,
      totalTickets: qtd_por_usuario,
      tma: formatTime(avgTMA),
      tmr: formatTime(avgTME),
      tempo_logado: getTempoLogadoTotal(user.UserSessions),
      sessoes: user.UserSessions.map((session) => ({
        login: session.loginAt.toISOString(),
        logout: session.logoutAt ? session.logoutAt.toISOString() : null,
        tempo_logado: getTempoLogado(session),
      })),
      deleted: deletedUsers.some((deletedUser) => deletedUser.id === user.id),
    };
  });

  return formattedUsers;
};
