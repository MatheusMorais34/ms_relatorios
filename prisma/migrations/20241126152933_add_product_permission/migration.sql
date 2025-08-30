CREATE TABLE "ProductPermission" (
    "id" SERIAL PRIMARY KEY,
    "tenantId" INT NOT NULL,
    "Produto" VARCHAR(255) NOT NULL,
    "permission" BOOLEAN NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    "updatedAt" TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    CONSTRAINT "fk_tenant" FOREIGN KEY ("tenantId") REFERENCES "Tenants" ("id") ON DELETE CASCADE
);

-- AddForeignKey
ALTER TABLE "ProductPermission" ADD CONSTRAINT "ProductPermission_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;