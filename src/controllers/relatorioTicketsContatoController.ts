import { Request, Response } from 'express';
import prisma from "../utils/prismaClient";
import { format } from "@fast-csv/format"; 
import { pipeline } from "stream";
import { promisify } from "util";

interface RelatorioContato {
    id: number | null; 
    nomeCliente: string;
    telefone: string;
    dataHoraInicio: string;
    dataHoraFinalizacao: string;
    totalTickets: number;
    tempoTotalAtendimento: number;
    tags: string[]; 
}



export const relatorioDetalhado = async (req: Request, res: Response) => {
    try {
        const { tenantId, date, page = 1, pageSize = 5 } = req.query;

        if (!tenantId) {
            return res.status(400).json({ error: "Tenant ID é obrigatório." });
        }

        const pageNumber = Number(page);
        const pageSizeNumber = Number(pageSize);

        const dateFilter = date
            ? {
                  createdAt: {
                      gte: new Date(`${date}T00:00:00Z`),
                      lte: new Date(`${date}T23:59:59Z`),
                  },
              }
            : {};

        const skip = (pageNumber - 1) * pageSizeNumber;
        const take = pageSizeNumber;

        const tickets = await prisma.tickets.findMany({
            where: {
                tenantId: parseInt(tenantId as string, 10),
                ...dateFilter,
            },
            skip,
            take,
            include: {
                Contacts: {
                    include: {
                        ContactTags: {
                            include: {
                                Tags: true,
                            },
                        },
                    },
                },
            },
        });

        const totalTickets = await prisma.tickets.count({
            where: {
                tenantId: parseInt(tenantId as string, 10),
                ...dateFilter,
            },
        });

        const convertBigIntToString = (obj: any): any => {
            if (typeof obj === "bigint") {
                return obj.toString();
            }
            if (Array.isArray(obj)) {
                return obj.map(convertBigIntToString);
            }
            if (typeof obj === "object" && obj !== null) {
                const newObj: any = {};
                for (const key in obj) {
                    if (obj.hasOwnProperty(key)) {
                        newObj[key] = convertBigIntToString(obj[key]);
                    }
                }
                return newObj;
            }
            return obj;
        };

        const formatarTempo = (segundosTotais: number) => {
            const dias = Math.floor(segundosTotais / 86400);
            const horas = Math.floor((segundosTotais % 86400) / 3600);
            const minutos = Math.floor((segundosTotais % 3600) / 60);
            const segundos = segundosTotais % 60;

            return `${dias} dias - ${String(horas).padStart(2, "0")}:${String(minutos).padStart(2, "0")}:${String(segundos).padStart(2, "0")}`;
        };

        const dataRelatorio = tickets.map((ticket) => {
            const contato = ticket.Contacts;

            if (!contato) {
                return null;
            }

            const tags = contato.ContactTags.map((ct) => ct.Tags.tag);

            // Cálculo correto do tempo de atendimento: diferença entre createdAt e closedAt
            const startTime = ticket.createdAt ? new Date(ticket.createdAt).getTime() : 0;
            const endTime = ticket.updatedAt ? new Date(ticket.updatedAt).getTime() : Date.now();

            const closedAtTime = ticket.closedAt
                ? typeof ticket.closedAt === 'bigint'
                    ? Number(ticket.closedAt) // Converte bigint para number
                    : new Date(ticket.closedAt).getTime() // Caso contrário, usa a data diretamente
                : Date.now(); // Caso não exista, utiliza o momento atual

            const atendimento = Math.max(0, closedAtTime - startTime); // Garante que o tempo não seja negativo
            const atendimentoSegundos = Math.floor(atendimento / 1000); // Converte para segundos

            const dataHoraInicio = ticket.createdAt ? ticket.createdAt.toISOString() : null;
            const dataHoraFinalizacao = ticket.updatedAt ? ticket.updatedAt.toISOString() : null;
            const dataHoraFechamento = ticket.closedAt ? new Date(closedAtTime).toISOString() : null;

            return {
                id: ticket.id,
                contactId: contato.id,
                nomeCliente: contato.name,
                telefone: contato.number,
                tags,
                dataHoraInicio,
                dataHoraFinalizacao,
                dataHoraFechamento,
                totalTickets: tickets.filter((t) => t.contactId === contato.id).length,
                atendimento: atendimentoSegundos,
                atendimentoFormatado: formatarTempo(atendimentoSegundos),
            };
        }).filter((item) => item !== null);

        const ticketsToReturn = convertBigIntToString(dataRelatorio);

        res.status(200).json({
            data: ticketsToReturn,
            pagination: {
                totalItems: totalTickets,
                totalPages: Math.ceil(totalTickets / pageSizeNumber),
                currentPage: pageNumber,
                pageSize: pageSizeNumber,
            },
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: "Erro ao gerar relatório detalhado." });
    }
};
export const relatorioDetalhadoCsvController = async (req: Request, res: Response) => {
    try {
        const { tenantId, date } = req.query;

        if (!tenantId) {
            return res.status(400).json({ error: "O tenantId é obrigatório." });
        }

        const dateFilter = date
            ? {
                  createdAt: {
                      gte: new Date(`${date}T00:00:00Z`),
                      lte: new Date(`${date}T23:59:59Z`),
                  },
              }
            : {};

        // Consulta os tickets com base no tenantId e data
        const tickets = await prisma.tickets.findMany({
            where: {
                tenantId: parseInt(tenantId as string, 10),
                ...dateFilter,
            },
            include: {
                Contacts: {
                    include: {
                        ContactTags: {
                            include: {
                                Tags: true,
                            },
                        },
                    },
                },
            },
        });

        const convertBigIntToString = (obj: any): any => {
            if (typeof obj === "bigint") {
                return obj.toString();
            }
            if (Array.isArray(obj)) {
                return obj.map(convertBigIntToString);
            }
            if (typeof obj === "object" && obj !== null) {
                const newObj: any = {};
                for (const key in obj) {
                    if (obj.hasOwnProperty(key)) {
                        newObj[key] = convertBigIntToString(obj[key]);
                    }
                }
                return newObj;
            }
            return obj;
        };

        // Função para formatar a data no padrão brasileiro
        const formatarDataBrasileira = (data: any) => {
            if (!data) return null;
            return new Date(data).toLocaleString("pt-BR", {
                day: "2-digit",
                month: "2-digit",
                year: "numeric",
                hour: "2-digit",
                minute: "2-digit",
                second: "2-digit",
            });
        };

        const formatarTempo = (segundosTotais: number) => {
            const dias = Math.floor(segundosTotais / 86400);
            const horas = Math.floor((segundosTotais % 86400) / 3600);
            const minutos = Math.floor((segundosTotais % 3600) / 60);
            const segundos = segundosTotais % 60;

            return `${dias} dias - ${String(horas).padStart(2, "0")}:${String(minutos).padStart(2, "0")}:${String(segundos).padStart(2, "0")}`;
        };

        const dataRelatorio = tickets.map((ticket) => {
            const contato = ticket.Contacts;

            if (!contato) {
                return null;
            }

            const tags = contato.ContactTags.map((ct) => ct.Tags.tag);

            const startTime = ticket.createdAt ? new Date(ticket.createdAt).getTime() : 0;
            const closedAtTime = ticket.closedAt
                ? typeof ticket.closedAt === "bigint"
                    ? Number(ticket.closedAt)
                    : new Date(ticket.closedAt).getTime()
                : Date.now();

            const atendimento = Math.max(0, closedAtTime - startTime);
            const atendimentoSegundos = Math.floor(atendimento / 1000);

            const dataHoraInicio = ticket.createdAt ? formatarDataBrasileira(ticket.createdAt) : null;
            const dataHoraFinalizacao = ticket.updatedAt ? formatarDataBrasileira(ticket.updatedAt) : null;
            const dataHoraFechamento = ticket.closedAt ? formatarDataBrasileira(closedAtTime) : null;

            return {
                id: ticket.id,
                contactId: contato.id,
                nomeCliente: contato.name,
                telefone: contato.number,
                tags,
                dataHoraInicio,
                dataHoraFinalizacao,
                dataHoraFechamento,
                totalTickets: tickets.filter((t) => t.contactId === contato.id).length,
                
                atendimento: formatarTempo(atendimentoSegundos),
            };
        }).filter((item) => item !== null);

        const ticketsToReturn = convertBigIntToString(dataRelatorio);

        // Configurando os cabeçalhos da resposta para CSV
        res.setHeader("Content-Type", "text/csv; charset=utf-8");
        res.setHeader("Content-Disposition", "attachment; filename=relatorios-por-contato.csv");

        const csvStream = format({ headers: true, writeBOM: true });
        const streamPipeline = promisify(pipeline);

        // Escreve os dados no CSV
        ticketsToReturn.forEach((ticket: any) => {
            csvStream.write({
                id: ticket.id,
                contactId: ticket.contactId,
                nomeCliente: ticket.nomeCliente,
                telefone: ticket.telefone,
                tags: ticket.tags.join(", "),
                dataHoraInicio: ticket.dataHoraInicio,
                dataHoraFinalizacao: ticket.dataHoraFinalizacao,
                dataHoraFechamento: ticket.dataHoraFechamento,
                totalTickets: ticket.totalTickets,
                
                atendimento: ticket.atendimentoFormatado,
            });
        });

        csvStream.end();

        await streamPipeline(csvStream, res);
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: "Erro ao gerar relatório CSV detalhado." });
    }
};

