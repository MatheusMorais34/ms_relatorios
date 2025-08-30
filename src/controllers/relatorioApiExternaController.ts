import { Request, Response } from "express";
import { z } from "zod";
import { getApiLogReportByTenantId } from "../services/relatorioApiExternaService";
import { verifyUserToken } from "../middlewares/verifyUserToken";
import { format } from "@fast-csv/format";
import { pipeline } from "stream";
import { promisify } from "util";

const relatorioApiSchema = z.object({
  data_inicio: z
    .string()
    .optional()
    .refine((val) => !val || !isNaN(Date.parse(val)), {
      message: "Data de início inválida",
    })
    .transform((val) => (val ? new Date(val) : undefined)),
  data_fim: z
    .string()
    .optional()
    .refine((val) => !val || !isNaN(Date.parse(val)), {
      message: "Data de fim inválida",
    })
    .transform((val) => (val ? new Date(val) : undefined)),
  status: z
    .string()
    .optional()
    .transform((val) => (val ? parseInt(val, 10) : undefined)),
  pageNumber: z
    .string()
    .optional()
    .transform((val) => (val ? parseInt(val) : 1)),
  perPage: z
    .string()

    .optional()
    .transform((val) => (val ? parseInt(val) : 40)),

  paginate: z.boolean().optional().default(true),
});

export const relatorioApiController = async (req: Request, res: Response) => {
  try {
    // Validando os parâmetros da requisição
    const params = relatorioApiSchema.parse(req.query);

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
    };

    const apiLogs = await getApiLogReportByTenantId(data);
    res.json(apiLogs);
  } catch (error) {
    if (error instanceof z.ZodError) {
      return res.status(400).json({ error: error.errors });
    }
    res.status(500).json({ error: "Erro ao obter relatório de APIs" });
  }
};

export const relatorioApiCsvController = async (
  req: Request,
  res: Response
) => {
  try {
    // Validando os parâmetros da requisição
    const params = relatorioApiSchema.parse(req.query);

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
      paginate: false,
    };

    const apiLogs = await getApiLogReportByTenantId(data) as any[]

    // Configurando o cabeçalho da resposta para CSV em UTF-8
    res.setHeader("Content-Type", "text/csv; charset=utf-8");
    res.setHeader(
      "Content-Disposition",
      "attachment; filename=relatorio_apis.csv"
    );

    const csvStream = format({ headers: true, writeBOM: true });
    const streamPipeline = promisify(pipeline);

    const formatDate = (date: Date) => {
      const day = String(date.getDate()).padStart(2, "0");
      const month = String(date.getMonth() + 1).padStart(2, "0");
      const year = date.getFullYear();
      return `${day}-${month}-${year}`;
    };

    // Mapeando os resultados para o formato desejado e escrevendo no CSV
    apiLogs.forEach((log) => {
      csvStream.write({
        id: log.id,
        tipo: log.tipo,
        status: log.status,
        origem: log.origem,
        resposta: log.resposta,
        data: formatDate(log.data),
        hora: log.data.toISOString().split("T")[1].split(".")[0],
        agente: log.agente,
      });
    });

    csvStream.end();

    await streamPipeline(csvStream, res);
  } catch (error) {
    if (error instanceof z.ZodError) {
      return res.status(400).json({ error: error.errors });
    }
    res.status(500).json({ error: "Erro ao obter relatório de APIs" });
  }
};
