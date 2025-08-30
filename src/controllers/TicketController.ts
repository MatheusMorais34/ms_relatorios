import { Request, Response } from "express";
import prisma from "../utils/prismaClient";
import { format } from "@fast-csv/format"; 
import { pipeline } from "stream";
import { promisify } from "util";

export const getTicketsReport = async (req: Request, res: Response) => {
    try {
      const { tenantId, page = 1, pageSize = 5 } = req.query; // Adicionando valor padrão para page e pageSize
  
      // Verifica se o tenantId foi fornecido
      if (!tenantId) {
        return res.status(400).json({ message: "O tenantId é obrigatório." });
      }
  
      // Converte tenantId para número
      const tenantIdNumber = Number(tenantId);
  
      // Calcula o offset e o limite para a paginação
      const skip = (Number(page) - 1) * Number(pageSize);
      const take = Number(pageSize);
  
      // Consulta os tickets com paginação
      const tickets = await prisma.tickets.findMany({
        where: {
          tenantId: tenantIdNumber,
          contactId: {
            not: null,
          },
        },
        select: {
          id: true,
          contactId: true,
          createdAt: true,
          startedAttendanceAt: true,
          closedAt: true,
          Contacts: {
            select: {
              name: true,
              number: true,
            },
          },
        },
        skip, 
        take, 
      });
  
      // Conta o número total de tickets
      const totalTickets = await prisma.tickets.count({
        where: {
          tenantId: tenantIdNumber,
          contactId: {
            not: null,
          },
        },
      });
  
      // Monta a resposta com os dados e informações de paginação
      const report = tickets.map((ticket) => ({
        id: ticket.id,
        nomeCliente: ticket.Contacts?.name || "N/A",
        telefone: ticket.Contacts?.number || "N/A",
        entrada: ticket.createdAt,
        dataHoraInicio: ticket.startedAttendanceAt
          ? new Date(Number(ticket.startedAttendanceAt)).toISOString()
          : "N/A",
        dataHoraFinalizacao: ticket.closedAt
          ? new Date(Number(ticket.closedAt)).toISOString()
          : "N/A",
      }));
  
      // Responde com os dados formatados e as informações de paginação
      res.status(200).json({
        data: report,
        pagination: {
          totalItems: totalTickets,
          totalPages: Math.ceil(totalTickets / Number(pageSize)),
          currentPage: Number(page),
          pageSize: Number(pageSize),
        },
      });
    } catch (error) {
      console.error("Erro ao buscar relatórios de tickets:", error);
      res.status(500).json({ message: "Erro ao buscar relatórios de tickets." });
    }
  };
  

export const relatorioTicketsCsvController = async (req: Request, res: Response) => {
    try {
      const { tenantId } = req.query;
  
      // Verifica se o tenantId foi fornecido
      if (!tenantId) {
        return res.status(400).json({ error: "O tenantId é obrigatório" });
      }
  
      // Consulta os tickets e dados relacionados de contatos para o tenantId especificado
      const tickets = await prisma.tickets.findMany({
        where: {
          tenantId: Number(tenantId),
          contactId: {
            not: null,
          },
        },
        select: {
          id: true,
          contactId: true,
          createdAt: true,
          startedAttendanceAt: true,
          closedAt: true,
          Contacts: {
            select: {
              name: true,
              number: true,
            },
          },
        },
      });
  
      // Mapeando os dados no formato desejado
      const report = tickets.map((ticket) => ({
        id: ticket.id,
        nomeCliente: ticket.Contacts?.name || "N/A",
        telefone: ticket.Contacts?.number || "N/A",
        entrada: ticket.createdAt ? new Date(ticket.createdAt).toISOString() : "N/A",
        dataHoraInicio: ticket.startedAttendanceAt
          ? new Date(Number(ticket.startedAttendanceAt)).toISOString()
          : "N/A",
        dataHoraFinalizacao: ticket.closedAt
          ? new Date(Number(ticket.closedAt)).toISOString()
          : "N/A",
      }));
  
      // Configurando o cabeçalho da resposta para CSV em UTF-8
      res.setHeader("Content-Type", "text/csv; charset=utf-8");
      res.setHeader(
        "Content-Disposition",
        "attachment; filename=relatorio_tickets.csv"
      );
  
      const csvStream = format({ headers: true, writeBOM: true });
      const streamPipeline = promisify(pipeline);
  
      // Escrevendo os dados do relatório no CSV
      report.forEach((ticket) => {
        csvStream.write({
          id: ticket.id,
          NomeCliente: ticket.nomeCliente,
          Telefone: ticket.telefone,
          Entrada: ticket.entrada,
          DataHoraInicio: ticket.dataHoraInicio,
          DataHoraFinalizacao: ticket.dataHoraFinalizacao,
        });
      });
  
      csvStream.end();
  
      await streamPipeline(csvStream, res);
    } catch (error) {
      console.error("Erro ao gerar relatório CSV de tickets:", error);
      res.status(500).json({ error: "Erro ao gerar relatório de tickets" });
    }
  };