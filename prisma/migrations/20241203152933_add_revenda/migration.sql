-- Criar a tabela Revenda
CREATE TABLE "Revenda" (
    "id" SERIAL PRIMARY KEY,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "name" VARCHAR(255) NOT NULL DEFAULT '',
    "maxTenants" INT,
    "maxChannels" INT,
    "maxUsers" INT,
    "storage" INT,
    "identity" VARCHAR(255) DEFAULT '',
    "logo" VARCHAR(255) DEFAULT '',
    "icon" VARCHAR(255) DEFAULT '',
    "title" VARCHAR(255) DEFAULT '',
    "dominio" VARCHAR(255) DEFAULT ''
);

-- Adicionar a coluna revendaId na tabela Tenants
ALTER TABLE "Tenants"
ADD COLUMN "revendaId" INT;

-- Adicionar a chave estrangeira para a coluna revendaId na tabela Tenants
ALTER TABLE "Tenants"
ADD CONSTRAINT "fk_revenda"
FOREIGN KEY ("revendaId") REFERENCES "Revenda" ("id")
ON DELETE SET NULL ON UPDATE CASCADE;


-- adicionar a coluna revendaId na tabela Users
ALTER TABLE "Users"
ADD COLUMN "revendaId" INT;

-- Adicionar a chave estrangeira para a coluna revendaId na tabela Users
ALTER TABLE "Users"
ADD CONSTRAINT "fk_revenda_users"
FOREIGN KEY ("revendaId") REFERENCES "Revenda" ("id")
ON DELETE SET NULL ON UPDATE CASCADE;