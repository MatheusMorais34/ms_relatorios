-- CreateTable
CREATE TABLE "ApiMultcanais" (
    "id" SERIAL NOT NULL,
    "apiConfig" UUID NOT NULL,
    "whatsapps" INTEGER NOT NULL,
    "ordem" INTEGER NOT NULL,
    "lastMessage" TIMESTAMP(3),
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "ApiMultcanais_pkey" PRIMARY KEY ("id")
);

-- AddForeignKey
ALTER TABLE "ApiMultcanais" ADD CONSTRAINT "ApiMultcanais_apiConfig_fkey" FOREIGN KEY ("apiConfig") REFERENCES "ApiConfigs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ApiMultcanais" ADD CONSTRAINT "ApiMultcanais_whatsapps_fkey" FOREIGN KEY ("whatsapps") REFERENCES "Whatsapps"("id") ON DELETE CASCADE ON UPDATE CASCADE;
