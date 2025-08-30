CREATE TABLE "DeletedUsers" (
    "id" SERIAL PRIMARY KEY,
    "userId" INT NOT NULL,
    "tenantId" INT NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "lastLogin" TIMESTAMPTZ(6),
    "lastLogout" TIMESTAMPTZ(6),
    "createdAt" TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    "deletedAt" TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT "fk_tenant" FOREIGN KEY ("tenantId") REFERENCES "Tenants" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);