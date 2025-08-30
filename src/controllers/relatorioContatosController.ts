import { Request, Response } from "express";
import { z } from "zod";
import { getRelatorioContatos } from "../services/relatorioContatosService";
import { verifyUserToken } from "../middlewares/verifyUserToken";
import { format } from "@fast-csv/format";
import { promisify } from "util";
import { pipeline } from "stream";

const relatorioContatosSchema = z.object({
  data_inicio: z.string().optional(),
  data_fim: z.string().optional(),
  ddd: z
    .string()
    .optional()
    .transform((val) => (val ? val.split(",").map(Number) : undefined)),
  etiquetas: z
    .array(z.string())
    .optional()
    .transform((val) => (val ? val.map(Number) : undefined)),
  carteiras: z
    .array(z.string())
    .optional()
    .transform((val) => (val ? val.map(Number) : undefined)),
  isGroup: z
    .string()
    .optional()
    .transform((val) =>
      val === "true" ? true : val === "false" ? false : false
    ),
  nome: z.string().optional(),
  cnpj: z.string().optional(),
  empresa: z.string().optional(),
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

export const relatorioContatosController = async (
  req: Request,
  res: Response
) => {
  try {
    const params = relatorioContatosSchema.parse(req.query);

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

    const contatos = await getRelatorioContatos(data);
    res.json(contatos);
  } catch (error) {
    if (error instanceof z.ZodError) {
      return res.status(400).json({ error: error.errors });
    }
    res.status(500).json({ error: "Erro ao obter relatório de contatos" });
  }
};

export const relatorioContatosCsvController = async (
  req: Request,
  res: Response
) => {
  try {
    const params = relatorioContatosSchema.parse(req.query);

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

    const contatos = (await getRelatorioContatos(data)) as any[];

    res.setHeader("Content-Type", "text/csv; charset=utf-8");

    const csvStream = format({ headers: true, writeBOM: true });
    const streamPipeline = promisify(pipeline);

    contatos.forEach((contato) => {
      const csvRow: any = {
        id: contato.id,
        nome: contato.nome,
        Número: contato.Número,
        Email: contato.Email,
        cpf: contato.cpf,
        Empresa: contato.Empresa,
        Carteira: contato.Carteira,
        Etiquetas: contato.Etiquetas,
      };

      // Adicionando campos personalizados ao csvRow
      if (contato.ContactCustomFields) {
        contato.ContactCustomFields.forEach((field: any) => {
          csvRow[field.name] = field.value;
        });
      }

      csvStream.write(csvRow);
    });

    csvStream.end();

    await streamPipeline(csvStream, res);
  } catch (error) {
    if (error instanceof z.ZodError) {
      return res.status(400).json({ error: error.errors });
    }
    res.status(500).json({ error: "Erro ao obter relatório de contatos" });
  }
};
