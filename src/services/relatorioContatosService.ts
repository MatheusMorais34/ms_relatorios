import prisma from "../utils/prismaClient";

interface RelatorioContatosParams {
  data_inicio?: string;
  data_fim?: string;
  ddd?: number[];
  etiquetas?: number[];
  carteiras?: number[];
  tenantId: number;
  isGroup?: boolean;
  nome?: string;
  cnpj?: string;
  empresa?: string;
  pageNumber: number;
  perPage: number;
  paginate?: boolean;
}

export const getRelatorioContatos = async (params: RelatorioContatosParams) => {
  const {
    data_inicio,
    data_fim,
    ddd,
    etiquetas,
    carteiras,
    tenantId,
    isGroup,
    nome,
    cnpj,
    empresa,
  } = params;

  const where: any = {};

  if (data_inicio) {
    where.createdAt = { gte: new Date(data_inicio) };
  }

  if (data_fim) {
    where.createdAt = { ...where.createdAt, lte: new Date(data_fim) };
  }

  if (ddd && ddd.length > 0) {
    where.OR = ddd.map((d) => ({
      number: {
        contains: `55${d.toString().padStart(2, "0")}`,
      },
    }));
  }

  if (etiquetas && etiquetas.length > 0) {
    where.ContactTags = {
      some: {
        tagId: {
          in: etiquetas,
        },
      },
    };
  }

  if (carteiras && carteiras.length > 0) {
    where.ContactWallets = {
      some: {
        walletId: {
          in: carteiras,
        },
      },
    };
  }

  where.isGroup = isGroup;
  where.tenantId = tenantId;

  if (nome) {
    where.name = {
      contains: nome,
    };
  }

  if (cnpj) {
    where.cpf = {
      contains: cnpj,
    };
  }

  if (empresa) {
    where.businessName = {
      contains: empresa,
    };
  }

  const totalCount = await prisma.contacts.count({ where });

  if (params.paginate) {
    const skip = (params.pageNumber - 1) * params.perPage;
    const take = params.perPage;

    const contatos = await prisma.contacts.findMany({
      where,
      skip,
      take,
      select: {
        id: true,
        name: true,
        number: true,
        email: true,
        cpf: true,
        businessName: true,
        ContactWallets: {
          select: {
            Users: {
              select: {
                name: true,
              },
            },
          },
        },
        ContactTags: {
          select: {
            Tags: {
              select: {
                tag: true,
              },
            },
          },
        },
        ContactCustomFields: {
          select: {
            name: true,
            value: true,
          },
        },
      },
      orderBy: {
        createdAt: "desc",
      },
    });

    const formattedContatos = contatos.map((contato) => ({
      id: contato.id,
      nome: contato.name,
      Número: contato.number,
      Email: contato.email,
      cpf: contato.cpf,
      Empresa: contato.businessName,
      Carteira: contato.ContactWallets.map((wallet) => wallet.Users.name).join(
        ", "
      ),
      Etiquetas: contato.ContactTags.map((tag) => tag.Tags.tag).join(", "),
      ContactCustomFields: contato.ContactCustomFields,
    }));

    const hasMore = skip + take < totalCount;

    return {
      data: formattedContatos,
      count: totalCount,
      hasMore,
    };
  }

  const contatos = await prisma.contacts.findMany({
    where,
    select: {
      id: true,
      name: true,
      number: true,
      email: true,
      cpf: true,
      businessName: true,
      ContactWallets: {
        select: {
          Users: {
            select: {
              name: true,
            },
          },
        },
      },
      ContactTags: {
        select: {
          Tags: {
            select: {
              tag: true,
            },
          },
        },
      },
      ContactCustomFields: {
        select: {
          name: true,
          value: true,
        },
      },
    },
  });

  const formattedContatos = contatos.map((contato) => ({
    id: contato.id,
    nome: contato.name,
    Número: contato.number,
    Email: contato.email,
    cpf: contato.cpf,
    Empresa: contato.businessName,
    Carteira: contato.ContactWallets.map((wallet) => wallet.Users.name).join(
      ", "
    ),
    Etiquetas: contato.ContactTags.map((tag) => tag.Tags.tag).join(", "),
    ContactCustomFields: contato.ContactCustomFields,
  }));

  return formattedContatos;
};
