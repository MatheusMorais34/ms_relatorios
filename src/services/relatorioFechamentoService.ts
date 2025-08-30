import prisma from "../utils/prismaClient";

interface RelatorioFechamentoParams {
  type?: string[];
  revendaId?: number;
  pageNumber: number;
  perPage: number;
  paginate?: boolean;
}

export const getRelatorioFechamento = async (
  params: RelatorioFechamentoParams
) => {
  const { type,  } = params;

  const where: any = {};

  if (type && type.length > 0) {
    where.type = {
      in: type,
    };
  }

  if (params.revendaId) {
    where.revendaId = params.revendaId;
  }
  
  const select = {
    id: true,
    status: true,
    identity: true,
    name: true,
    maxUsers: true,
    maxConnections: true,
    createdAt: true,
    trial: true,
    trialPeriod: true,
    type: true,
    _count: {
      select: {
        Users_Users_tenantIdToTenants: true,
        Whatsapps: true,
      },
    },
  };

  if (params.paginate) {
    const skip = (params.pageNumber - 1) * params.perPage;
    const take = params.perPage;

    const result = await prisma.tenants.findMany({
      orderBy: { id: "asc" },
      where,
      skip,
      take,
      select,
    });

    const dados = result.map((tenant) => {
      return {
        id: tenant.id,
        status: tenant.status == "active" ? "Ativo" : "Inativo",
        cnpj: tenant.identity,
        nome: tenant.name,
        max_usuarios: tenant.maxUsers,
        max_canais: tenant.maxConnections,
        total_usuarios: tenant._count.Users_Users_tenantIdToTenants,
        total_canais: tenant._count.Whatsapps,
        data: tenant.createdAt,
        Teste: tenant.trial == "disabled" ? "Não" : "Sim",
        Tempo_teste: tenant.trialPeriod,
        tipo: tenant.type,
      };
    });

    const hasMore = skip + take < dados.length;

    return {
      data: dados,
      count: dados.length,
      hasMore,
    };
  } else {
    const result = await prisma.tenants.findMany({
      orderBy: { id: "asc" },
      where,
      select,
    });

    const dados = result.map((tenant) => {
      return {
        id: tenant.id,
        status: tenant.status == "active" ? "Ativo" : "Inativo",
        cnpj: tenant.identity,
        nome: tenant.name,
        max_usuarios: tenant.maxUsers,
        max_canais: tenant.maxConnections,
        total_usuarios: tenant._count.Users_Users_tenantIdToTenants,
        total_canais: tenant._count.Whatsapps,
        data: tenant.createdAt,
        Teste: tenant.trial == "disabled" ? "Não" : "Sim",
        Tempo_teste: tenant.trialPeriod,
        tipo: tenant.type,
      };
    });

    return dados;
  }
};
