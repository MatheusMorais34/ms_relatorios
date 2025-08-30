import { Request, Response } from "express";
import { z } from "zod";
import { getRelatorioFechamento } from "../services/relatorioFechamentoService";
import { verifyUserToken } from "../middlewares/verifyUserToken";
import { format } from "@fast-csv/format";
import { promisify } from "util";
import { pipeline } from "stream";

const relatorioFechamentoSchema = z.object({
  type: z.array(z.string()).optional(),
  revendaId: z
    .string()
    .optional()
    .transform((val) => (val ? parseInt(val) : undefined)),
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

export const relatorioFechamentoController = async (
  req: any,
  res: Response
) => {
  try {
    // Validando os parâmetros da requisição
    const params = relatorioFechamentoSchema.parse(req.query);

    const user = req.user;
    const data = await getRelatorioFechamento({
      ...params,
      revendaId: user.profile == "revenda" ? user.revendaId : params.revendaId,
    });

    return res.status(200).json(data);
  } catch (error) {
    if (error instanceof z.ZodError) {
      return res.status(400).json({ error: error.errors });
    }
    console.error("Error fetching relatorio fechamento:", error);
    return res
      .status(500)
      .json({ error: "Erro ao obter relatório de fechamento" });
  }
};

export const exportRelatorioFechamentoController = async (
  req: any,
  res: Response
) => {
  try {
    // Validando os parâmetros da requisição
    const params = relatorioFechamentoSchema.parse(req.query);

    const user = req.user;

    const parametros = {
      ...params,
      paginate: false,
      revendaId: user.profile == "revenda" ? user.revendaId : params.revendaId,
    };

    const data = (await getRelatorioFechamento(parametros)) as any[];
    res.setHeader("Content-Type", "text/csv; charset=utf-8");

    const csvStream = format({ headers: true, writeBOM: true });
    const streamPipeline = promisify(pipeline);

    data.forEach((relatorio) => {
      const formatDate = (date: Date) => {
        const dataFormatada = date.toISOString().split("T")[0];
        const [year, month, day] = dataFormatada.split("-");
        return `${day}-${month}-${year}`;
      };

      console.log(relatorio.data.toISOString().split("T")[1].split(".")[0]);

      csvStream.write({
        id: relatorio.id,
        Status: relatorio.status,
        CNPJ: relatorio.cnpj,
        Nome: relatorio.nome,
        "Maximo de usuarios": relatorio.max_usuarios,
        "Maximo de canais": relatorio.max_canais,
        "Total de usuarios": relatorio.total_usuarios,
        "Total de canais": relatorio.total_canais,
        "Data de criação": formatDate(relatorio.data),
        "Hora de criação": relatorio.data
          .toISOString()
          .split("T")[1]
          .split(".")[0],
        Teste: relatorio.Teste == "disabled" ? "Não" : "Sim",
        "Tempo de teste (dias)": relatorio.Tempo_teste,
        Tipo: relatorio.tipo,
      });
    });

    csvStream.end();

    await streamPipeline(csvStream, res);
  } catch (error) {
    if (error instanceof z.ZodError) {
      return res.status(400).json({ error: error.errors });
    }
    console.error("Error fetching relatorio fechamento:", error);
    return res
      .status(500)
      .json({ error: "Erro ao exportar relatório de fechamento" });
  }
};
