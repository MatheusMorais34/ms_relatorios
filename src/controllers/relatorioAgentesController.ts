import { Request, Response } from "express";
import { z } from "zod";
import { getRelatorioAgentes } from "../services/relatorioAgentesService";
import { verifyUserToken } from "../middlewares/verifyUserToken";
import { format } from "@fast-csv/format";
import { pipeline } from "stream";
import { promisify } from "util";

const relatorioAgentesSchema = z.object({
  data: z
    .string()
    .refine((val) => !isNaN(Date.parse(val)), {
      message: "Data de início inválida",
    })
    .transform((val) => new Date(val)),

  userIds: z
    .array(z.string())
    .optional()
    .transform((val) => (val ? val.map(Number) : undefined)),
  filtroAgentes: z
    .string()
    .optional()
    .transform((val) => val || "todos"),
});

export const relatorioAgentesController = async (
  req: Request,
  res: Response
) => {
  try {
    // Validando os parâmetros da requisição
    const params = relatorioAgentesSchema.parse(req.query);

    const token = req.headers.authorization?.split(" ")[1];

    if (!token) {
      return res.status(401).json({ error: "Token não informado" });
    }

    const user = await verifyUserToken(token);

    if (!user) {
      return res.status(401).json({ error: "Token inválido" });
    }

    const data = {
      ...params,
      tenantId: user.tenantId,
      filtroAgentes: params.filtroAgentes as "todos" | "ativos" | "inativos",
    };

    const agentes = await getRelatorioAgentes(data);
    res.json(agentes);
  } catch (error) {
    if (error instanceof z.ZodError) {
      return res.status(400).json({ error: error.errors });
    }
    res.status(500).json({ error: "Erro ao obter relatório de agentes" });
  }
};

export const relatorioAgentesCsvController = async (
  req: Request,
  res: Response
) => {
  try {
    // Validando os parâmetros da requisição
    const params = relatorioAgentesSchema.parse(req.query);

    const token = req.headers.authorization?.split(" ")[1];

    if (!token) {
      return res.status(401).json({ error: "Token não informado" });
    }

    const user = await verifyUserToken(token);

    if (!user) {
      return res.status(401).json({ error: "Token inválido" });
    }

    const data = {
      ...params,
      tenantId: user.tenantId,
      filtroAgentes: params.filtroAgentes as "todos" | "ativos" | "inativos",
    };

    const agentes = await getRelatorioAgentes(data);

    // Configurando o cabeçalho da resposta para CSV em UTF-8
    res.setHeader("Content-Type", "text/csv; charset=utf-8");
    res.setHeader(
      "Content-Disposition",
      "attachment; filename=relatorio_agentes.csv"
    );

    const csvStream = format({ headers: true, writeBOM: true });
    const streamPipeline = promisify(pipeline);

    console.log(JSON.stringify(agentes));

    // Mapeando os resultados para o formato desejado e escrevendo no CSV
    agentes.forEach((agente: { sessoes: any[]; id: any; name: any; totalTickets: any; tma: any; tmr: any; tempo_logado: any; }) => {
      if (agente.sessoes.length > 0) {
        agente.sessoes.forEach((sessao) => {
          const loginDate = new Date(sessao.login);
          const logoutDate = sessao.logout ? new Date(sessao.logout) : null;

          const formatDate = (date: Date) => {
            const day = String(date.getDate()).padStart(2, "0");
            const month = String(date.getMonth() + 1).padStart(2, "0");
            const year = date.getFullYear();
            return `${day}-${month}-${year}`;
          };

          csvStream.write({
            id: agente.id,
            Nome: agente.name,
            total_tickets: agente.totalTickets,
            TMA: agente.tma,
            TMR: agente.tmr,
            tempo_logado_total: agente.tempo_logado,
            login_data: formatDate(loginDate),
            login_hora: loginDate.toISOString().split("T")[1].split(".")[0],
            logout_data: logoutDate ? formatDate(logoutDate) : null,
            logout_hora: logoutDate
              ? logoutDate.toISOString().split("T")[1].split(".")[0]
              : null,
            tempo_logado_sessao: sessao.tempo_logado,
          });
        });
      } else {
        csvStream.write({
          id: agente.id,
          Nome: agente.name,
          total_tickets: agente.totalTickets,
          TMA: agente.tma,
          TMR: agente.tmr,
          tempo_logado_total: agente.tempo_logado,
          login_data: null,
          login_hora: null,
          logout_data: null,
          logout_hora: null,
          tempo_logado_sessao: null,
        });
      }
    });

    csvStream.end();

    await streamPipeline(csvStream, res);
  } catch (error) {
    if (error instanceof z.ZodError) {
      return res.status(400).json({ error: error.errors });
    }
    res.status(500).json({ error: "Erro ao obter relatório de agentes" });
  }
};
