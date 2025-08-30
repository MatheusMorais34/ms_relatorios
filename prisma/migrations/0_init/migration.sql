-- CreateTable
CREATE TABLE "ApiConfigs" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "sessionId" INTEGER,
    "name" VARCHAR(255) NOT NULL DEFAULT '',
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "token" VARCHAR(255),
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL DEFAULT 1,
    "urlServiceStatus" TEXT,
    "urlMessageStatus" TEXT,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "authToken" TEXT,

    CONSTRAINT "ApiConfigs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ApiMessages" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "messageId" VARCHAR(255),
    "externalKey" VARCHAR(255),
    "body" TEXT NOT NULL,
    "ack" INTEGER NOT NULL DEFAULT 0,
    "number" VARCHAR(255) NOT NULL,
    "mediaName" TEXT,
    "timestamp" INTEGER,
    "sessionId" INTEGER,
    "tenantId" INTEGER NOT NULL DEFAULT 1,
    "messageWA" JSONB,
    "apiConfig" JSONB,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "mediaUrl" TEXT,

    CONSTRAINT "ApiMessages_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AutoReply" (
    "id" SERIAL NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "action" INTEGER NOT NULL DEFAULT 0,
    "userId" INTEGER,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "celularTeste" VARCHAR(255),
    "tenantId" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "AutoReply_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AutoReplyLogs" (
    "id" SERIAL NOT NULL,
    "autoReplyId" INTEGER NOT NULL,
    "autoReplyName" VARCHAR(255) NOT NULL,
    "stepsReplyId" INTEGER NOT NULL,
    "stepsReplyMessage" VARCHAR(255) NOT NULL,
    "wordsReply" VARCHAR(255) NOT NULL,
    "contactId" INTEGER,
    "ticketId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "AutoReplyLogs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Baileys" (
    "id" SERIAL NOT NULL,
    "whatsappId" INTEGER NOT NULL,
    "contacts" JSONB,
    "chats" JSONB,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "Baileys_pkey" PRIMARY KEY ("id","whatsappId")
);

-- CreateTable
CREATE TABLE "BaileysSessions" (
    "id" SERIAL NOT NULL,
    "whatsappId" INTEGER NOT NULL,
    "value" JSON,
    "name" VARCHAR(255),
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "BaileysSessions_pkey" PRIMARY KEY ("id","whatsappId")
);

-- CreateTable
CREATE TABLE "BanLists" (
    "id" SERIAL NOT NULL,
    "groupId" VARCHAR(255) NOT NULL,
    "number" TEXT NOT NULL,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "BanLists_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CampaignContacts" (
    "id" SERIAL NOT NULL,
    "messageRandom" VARCHAR(255) NOT NULL,
    "body" TEXT,
    "mediaName" VARCHAR(255),
    "messageId" VARCHAR(255),
    "jobId" VARCHAR(255),
    "ack" INTEGER NOT NULL DEFAULT 0,
    "timestamp" INTEGER,
    "contactId" INTEGER,
    "campaignId" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "CampaignContacts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Campaigns" (
    "id" SERIAL NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "start" TIMESTAMPTZ(6) NOT NULL,
    "status" VARCHAR(255) NOT NULL DEFAULT 'pending',
    "sessionId" INTEGER,
    "message1" TEXT NOT NULL,
    "message2" TEXT NOT NULL,
    "message3" TEXT NOT NULL,
    "mediaUrl" VARCHAR(255),
    "mediaType" VARCHAR(255),
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "delay" INTEGER NOT NULL DEFAULT 20,

    CONSTRAINT "Campaigns_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ChatFlow" (
    "id" SERIAL NOT NULL,
    "name" VARCHAR(255) NOT NULL DEFAULT '',
    "flow" JSON NOT NULL DEFAULT '{}',
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "celularTeste" VARCHAR(255),
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "isDeleted" BOOLEAN DEFAULT false,

    CONSTRAINT "ChatFlow_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ContactCustomFields" (
    "id" SERIAL NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "value" VARCHAR(255) NOT NULL,
    "contactId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "ContactCustomFields_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ContactTags" (
    "id" SERIAL NOT NULL,
    "tagId" INTEGER NOT NULL,
    "contactId" INTEGER NOT NULL,
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "ContactTags_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ContactWallets" (
    "id" SERIAL NOT NULL,
    "walletId" INTEGER NOT NULL,
    "contactId" INTEGER NOT NULL,
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "ContactWallets_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Contacts" (
    "id" SERIAL NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "number" VARCHAR(255),
    "profilePicUrl" TEXT,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "email" VARCHAR(255),
    "isGroup" BOOLEAN NOT NULL DEFAULT false,
    "tenantId" INTEGER NOT NULL DEFAULT 1,
    "pushname" VARCHAR(255),
    "isUser" BOOLEAN,
    "isWAContact" BOOLEAN,
    "telegramId" BIGINT,
    "instagramPK" BIGINT,
    "messengerId" TEXT,
    "kanban" INTEGER,
    "blocked" BOOLEAN DEFAULT false,
    "birthdayDate" VARCHAR(255),
    "cpf" VARCHAR(255),
    "firstName" VARCHAR(255),
    "businessName" VARCHAR(255),
    "lastName" VARCHAR(255),
    "hubSms" TEXT,
    "hubTelegram" TEXT,
    "hubWhatsapp" TEXT,
    "hubWidget" TEXT,
    "hubEmail" TEXT,
    "hubWebchat" TEXT,
    "hubMercadolivre" TEXT,
    "hubTiktok" TEXT,
    "hubLikedin" TEXT,
    "hubOlx" TEXT,
    "hubIfood" TEXT,
    "hubTwitter" TEXT,
    "hubYoutube" TEXT,

    CONSTRAINT "Contacts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FarewellMessages" (
    "id" SERIAL NOT NULL,
    "groupId" VARCHAR(255) NOT NULL,
    "message" TEXT NOT NULL,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "FarewellMessages_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FarewellPrivateMessages" (
    "id" SERIAL NOT NULL,
    "message" TEXT NOT NULL,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "title" TEXT,

    CONSTRAINT "FarewellPrivateMessages_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FastReply" (
    "id" SERIAL NOT NULL,
    "key" VARCHAR(255) NOT NULL,
    "message" TEXT NOT NULL,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "media" TEXT,
    "voice" TEXT,

    CONSTRAINT "FastReply_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "GhostLists" (
    "id" SERIAL NOT NULL,
    "shortcut" TEXT NOT NULL,
    "message" TEXT NOT NULL,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "GhostLists_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "GreetingMessages" (
    "id" SERIAL NOT NULL,
    "groupId" VARCHAR(255) NOT NULL,
    "message" TEXT NOT NULL,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "GreetingMessages_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "GroupLinkLists" (
    "id" SERIAL NOT NULL,
    "groupId" VARCHAR(255) NOT NULL,
    "name" TEXT NOT NULL,
    "link" TEXT NOT NULL,
    "participants" TEXT NOT NULL,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "GroupLinkLists_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "GroupMessages" (
    "id" SERIAL NOT NULL,
    "group" VARCHAR(255) NOT NULL,
    "userId" INTEGER,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "tenantId" INTEGER NOT NULL DEFAULT 1,
    "isActive" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "GroupMessages_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Kanbans" (
    "id" SERIAL NOT NULL,
    "name" VARCHAR(255),
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "position" INTEGER,

    CONSTRAINT "Kanbans_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LogTickets" (
    "id" SERIAL NOT NULL,
    "userId" INTEGER,
    "ticketId" INTEGER NOT NULL,
    "queueId" INTEGER,
    "type" VARCHAR(255) NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "tenantId" INTEGER,

    CONSTRAINT "LogTickets_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MessageUpserts" (
    "id" SERIAL NOT NULL,
    "body" TEXT,
    "mediaType" VARCHAR(255),
    "mediaUrl" VARCHAR(255),
    "ticketId" INTEGER,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "tenantId" INTEGER,
    "isEdited" BOOLEAN NOT NULL DEFAULT false,
    "isDeleted" BOOLEAN NOT NULL DEFAULT false,
    "isForwarded" BOOLEAN NOT NULL DEFAULT false,
    "remoteJid" VARCHAR(255) NOT NULL,
    "wid" VARCHAR(255),
    "dataJson" TEXT NOT NULL,
    "whatsappId" INTEGER,
    "imported" BOOLEAN NOT NULL DEFAULT false,
    "fromMe" BOOLEAN NOT NULL DEFAULT false,
    "ignore" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "MessageUpserts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Messages" (
    "id" VARCHAR(255) NOT NULL,
    "body" TEXT NOT NULL,
    "ack" INTEGER NOT NULL DEFAULT 0,
    "read" BOOLEAN NOT NULL DEFAULT false,
    "mediaType" VARCHAR(255),
    "mediaUrl" VARCHAR(255),
    "ticketId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "fromMe" BOOLEAN NOT NULL DEFAULT false,
    "isDeleted" BOOLEAN NOT NULL DEFAULT false,
    "contactId" INTEGER,
    "quotedMsgId" VARCHAR(255),
    "timestamp" BIGINT,
    "userId" INTEGER,
    "scheduleDate" TIMESTAMPTZ(6),
    "sendType" VARCHAR(255),
    "messageId" VARCHAR(255),
    "status" VARCHAR(255),
    "wabaMediaId" TEXT,
    "tenantId" INTEGER,
    "idFront" VARCHAR(255),
    "reaction" TEXT DEFAULT '',
    "reactionFromMe" TEXT DEFAULT '',
    "edition" TEXT DEFAULT '',
    "syncTime" TEXT DEFAULT '',
    "isSticker" BOOLEAN NOT NULL DEFAULT false,
    "templateLanguage" TEXT DEFAULT '',
    "templateName" TEXT DEFAULT '',
    "remoteJid" VARCHAR(255) DEFAULT '',
    "isDelayed" BOOLEAN,
    "dataJson" TEXT,

    CONSTRAINT "Messages_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MessagesOffLine" (
    "id" SERIAL NOT NULL,
    "body" TEXT NOT NULL,
    "ack" INTEGER NOT NULL DEFAULT 0,
    "read" BOOLEAN NOT NULL DEFAULT false,
    "mediaType" VARCHAR(255),
    "mediaUrl" VARCHAR(255),
    "userId" INTEGER,
    "ticketId" INTEGER NOT NULL,
    "fromMe" BOOLEAN NOT NULL DEFAULT false,
    "isDeleted" BOOLEAN NOT NULL DEFAULT false,
    "contactId" INTEGER,
    "quotedMsgId" VARCHAR(255),
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "MessagesOffLine_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Notifications" (
    "id" SERIAL NOT NULL,
    "message" TEXT NOT NULL,
    "isRead" BOOLEAN NOT NULL DEFAULT false,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "Notifications_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ParticipantsLists" (
    "id" SERIAL NOT NULL,
    "groupId" VARCHAR(255) NOT NULL,
    "number" TEXT NOT NULL,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL,
    "name" TEXT NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "ParticipantsLists_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Permissions" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Permissions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PrivateMessage" (
    "id" BIGSERIAL NOT NULL,
    "text" TEXT NOT NULL,
    "read" BOOLEAN NOT NULL DEFAULT false,
    "mediaType" VARCHAR(255),
    "mediaUrl" VARCHAR(255),
    "senderId" INTEGER,
    "receiverId" INTEGER,
    "groupId" INTEGER,
    "tenantId" INTEGER NOT NULL DEFAULT 1,
    "timestamp" BIGINT NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "PrivateMessage_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Queues" (
    "id" SERIAL NOT NULL,
    "queue" VARCHAR(255) NOT NULL,
    "userId" INTEGER,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "tenantId" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "Queues_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ReadPrivateMessageGroups" (
    "id" SERIAL NOT NULL,
    "internalMessageId" BIGINT,
    "userGroupId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "ReadPrivateMessageGroups_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SequelizeMeta" (
    "name" VARCHAR(255) NOT NULL,

    CONSTRAINT "SequelizeMeta_pkey" PRIMARY KEY ("name")
);

-- CreateTable
CREATE TABLE "Settings" (
    "key" VARCHAR(255) NOT NULL,
    "value" TEXT NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "tenantId" INTEGER NOT NULL DEFAULT 1,
    "id" INTEGER NOT NULL
);

-- CreateTable
CREATE TABLE "StepsReply" (
    "id" SERIAL NOT NULL,
    "reply" VARCHAR(255) NOT NULL,
    "idAutoReply" INTEGER,
    "userId" INTEGER,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "initialStep" BOOLEAN DEFAULT false,

    CONSTRAINT "StepsReply_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StepsReplyActions" (
    "id" SERIAL NOT NULL,
    "stepReplyId" INTEGER,
    "words" VARCHAR(255) NOT NULL,
    "action" INTEGER NOT NULL DEFAULT 0,
    "userId" INTEGER,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "nextStepId" INTEGER,
    "queueId" INTEGER,
    "userIdDestination" INTEGER,
    "replyDefinition" VARCHAR(255),

    CONSTRAINT "StepsReplyActions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tags" (
    "id" SERIAL NOT NULL,
    "tag" VARCHAR(255) NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "color" VARCHAR(255) NOT NULL,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "Tags_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TenantApis" (
    "id" SERIAL NOT NULL,
    "apiToken" TEXT NOT NULL,
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "TenantApis_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tenants" (
    "id" SERIAL NOT NULL,
    "status" VARCHAR(255) NOT NULL DEFAULT 'active',
    "ownerId" INTEGER,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "name" VARCHAR(255) NOT NULL DEFAULT '',
    "businessHours" JSONB DEFAULT '[{"day": 0, "hr1": "08:00", "hr2": "12:00", "hr3": "14:00", "hr4": "18:00", "type": "C", "label": "Domingo"}, {"day": 1, "hr1": "08:00", "hr2": "12:00", "hr3": "14:00", "hr4": "18:00", "type": "O", "label": "Segunda-Feira"}, {"day": 2, "hr1": "08:00", "hr2": "12:00", "hr3": "14:00", "hr4": "18:00", "type": "O", "label": "Terça-Feira"}, {"day": 3, "hr1": "08:00", "hr2": "12:00", "hr3": "14:00", "hr4": "18:00", "type": "O", "label": "Quarta-Feira"}, {"day": 4, "hr1": "08:00", "hr2": "12:00", "hr3": "14:00", "hr4": "18:00", "type": "O", "label": "Quinta-Feira"}, {"day": 5, "hr1": "08:00", "hr2": "12:00", "hr3": "14:00", "hr4": "18:00", "type": "O", "label": "Sexta-Feira"}, {"day": 6, "hr1": "08:00", "hr2": "12:00", "hr3": "14:00", "hr4": "18:00", "type": "C", "label": "Sábado"}]',
    "messageBusinessHours" TEXT DEFAULT 'Olá! Fantástico receber seu contato! No momento estamos ausentes e não poderemos lhe atender, mas vamos priorizar seu atendimento e retornaremos logo mais. Agradecemos muito o contato.',
    "maxUsers" INTEGER,
    "maxConnections" INTEGER,
    "asaasToken" TEXT,
    "asaasCustomerId" TEXT,
    "asaas" TEXT,
    "metaToken" TEXT DEFAULT 'bb7565682f36a97cd13fa5dc4c59b24f96a2e02dcfffd07f07af41d16f1b9ee7',
    "bmToken" TEXT DEFAULT '',
    "webhookChecked" TEXT DEFAULT '',
    "showChatBot" TEXT DEFAULT 'disabled',
    "maxRetries" INTEGER,
    "fixConnections" TEXT DEFAULT 'disabled',
    "forceAdmin" TEXT DEFAULT 'disabled',
    "smsToken" TEXT DEFAULT '',
    "acceptTerms" BOOLEAN NOT NULL DEFAULT true,
    "rating" JSONB DEFAULT '[{"label": "Ruim", "rating": 0}, {"label": "Regular", "rating": 1}, {"label": "Bom", "rating": 2}, {"label": "Muito Bom", "rating": 3}, {"label": "Excelente", "rating": 4}, {"label": "Incrível", "rating": 5}]',
    "nullTickets" TEXT DEFAULT 'disabled',
    "identity" TEXT DEFAULT '',
    "trial" TEXT,
    "trialPeriod" INTEGER,
    "systemColors" JSONB DEFAULT '[{"label": "Neutral", "neutral": "#E0E1E2"}, {"label": "Primary", "primary": "#5c67f2"}, {"label": "Secondary", "secondary": "#f5f5f9"}, {"label": "Accent", "accent": "#ff5c93"}, {"label": "Warning", "warning": "#ffeb3b"}, {"label": "Negative", "negative": "#f44336"}, {"label": "Positive", "positive": "#25d366"}, {"label": "Light", "light": "#8DB1DD"}]',
    "ticketLimit" INTEGER,
    "forcePendingUser" TEXT DEFAULT 'disabled',
    "groupTickets" TEXT DEFAULT 'disabled',
    "hubToken" TEXT,
    "noRedis" TEXT DEFAULT 'disabled',
    "updateNames" TEXT DEFAULT 'disabled',

    CONSTRAINT "Tenants_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TicketEvaluations" (
    "id" SERIAL NOT NULL,
    "evaluation" VARCHAR(255) NOT NULL,
    "attempts" INTEGER NOT NULL,
    "ticketId" INTEGER NOT NULL,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "TicketEvaluations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TicketNotes" (
    "id" SERIAL NOT NULL,
    "notes" TEXT NOT NULL,
    "ticketId" INTEGER NOT NULL,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "idFront" TEXT DEFAULT '',

    CONSTRAINT "TicketNotes_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TicketProtocols" (
    "id" SERIAL NOT NULL,
    "protocol" VARCHAR(255) NOT NULL,
    "ticketId" INTEGER NOT NULL,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "TicketProtocols_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tickets" (
    "id" SERIAL NOT NULL,
    "status" VARCHAR(255) NOT NULL DEFAULT 'pending',
    "lastMessage" TEXT,
    "contactId" INTEGER,
    "userId" INTEGER,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "whatsappId" INTEGER,
    "isGroup" BOOLEAN NOT NULL DEFAULT false,
    "autoReplyId" INTEGER,
    "stepAutoReplyId" INTEGER,
    "queueId" INTEGER,
    "tenantId" INTEGER NOT NULL DEFAULT 1,
    "unreadMessages" INTEGER,
    "answered" BOOLEAN DEFAULT true,
    "channel" VARCHAR(255) DEFAULT 'whatsapp',
    "chatFlowId" INTEGER,
    "stepChatFlow" VARCHAR(255),
    "lastMessageAt" BIGINT,
    "startedAttendanceAt" BIGINT,
    "closedAt" BIGINT,
    "isActiveDemand" BOOLEAN NOT NULL DEFAULT false,
    "botRetries" INTEGER NOT NULL DEFAULT 0,
    "lastInteractionBot" TIMESTAMPTZ(6),
    "apiConfig" JSONB,
    "isFarewellMessage" BOOLEAN NOT NULL DEFAULT false,
    "typebotStatus" BOOLEAN NOT NULL DEFAULT false,
    "typebotSessionId" VARCHAR(255),
    "chatgptStatus" BOOLEAN NOT NULL DEFAULT false,
    "dialogflowStatus" BOOLEAN NOT NULL DEFAULT false,
    "chatGptHistory" JSONB,
    "threadId" TEXT,
    "runId" TEXT,
    "outOpenHoursTries" INTEGER,
    "firstCall" BOOLEAN DEFAULT true,
    "lastCall" BOOLEAN DEFAULT true,
    "lastCallChatbot" BOOLEAN DEFAULT true,
    "typebotRestart" TEXT DEFAULT '',
    "typebotOff" TEXT DEFAULT '',
    "typebotName" TEXT DEFAULT '',
    "typebotUrl" TEXT DEFAULT '',
    "chatflowTransfer" BOOLEAN DEFAULT false,
    "n8nStatus" BOOLEAN NOT NULL DEFAULT false,
    "chatgptPrompt" TEXT,
    "assistantId" TEXT,
    "chatgptApiKey" TEXT,
    "chatgptOrganizationId" TEXT,
    "chatgptOff" TEXT,
    "imported" TIMESTAMPTZ(6),
    "difyStatus" BOOLEAN NOT NULL DEFAULT false,
    "difySessionId" VARCHAR(255),
    "difyUrl" VARCHAR(255),
    "difyType" VARCHAR(255),
    "difyKey" VARCHAR(255),
    "difyOff" VARCHAR(255),
    "difyRestart" VARCHAR(255),

    CONSTRAINT "Tickets_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TodoLists" (
    "id" BIGSERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "limitDate" TIMESTAMPTZ(6) NOT NULL,
    "owner" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "priority" TEXT NOT NULL,
    "comments" TEXT,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "TodoLists_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UserMessagesLog" (
    "id" SERIAL NOT NULL,
    "messageId" VARCHAR(255),
    "userId" INTEGER,
    "ticketId" INTEGER,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "UserMessagesLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UserPermissions" (
    "id" SERIAL NOT NULL,
    "userId" INTEGER NOT NULL,
    "permissionId" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "usersId" INTEGER,

    CONSTRAINT "UserPermissions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Users" (
    "id" SERIAL NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "passwordHash" VARCHAR(255) NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "profile" VARCHAR(255) NOT NULL DEFAULT 'admin',
    "tokenVersion" INTEGER NOT NULL DEFAULT 0,
    "tenantId" INTEGER NOT NULL DEFAULT 1,
    "lastLogin" TIMESTAMPTZ(6),
    "lastLogout" TIMESTAMPTZ(6),
    "isOnline" BOOLEAN DEFAULT false,
    "configs" JSON,
    "lastOnline" TIMESTAMPTZ(6),
    "status" VARCHAR(255) NOT NULL DEFAULT 'offline',
    "resetPasswordToken" VARCHAR(255),
    "resetPasswordExpires" TIMESTAMPTZ(6),
    "candeletemessages" BOOLEAN DEFAULT false,

    CONSTRAINT "Users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UsersPrivateGroups" (
    "id" SERIAL NOT NULL,
    "groupId" INTEGER NOT NULL,
    "userId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "UsersPrivateGroups_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UsersQueues" (
    "id" SERIAL NOT NULL,
    "queueId" INTEGER NOT NULL,
    "userId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "UsersQueues_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Whatsapps" (
    "id" SERIAL NOT NULL,
    "session" TEXT,
    "qrcode" TEXT,
    "status" VARCHAR(255),
    "battery" VARCHAR(255),
    "plugged" BOOLEAN,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "retries" INTEGER NOT NULL DEFAULT 0,
    "tenantId" INTEGER NOT NULL DEFAULT 1,
    "number" VARCHAR(255),
    "phone" JSONB,
    "isDeleted" BOOLEAN DEFAULT false,
    "tokenTelegram" VARCHAR(255),
    "type" VARCHAR(255) NOT NULL DEFAULT 'whatsapp',
    "instagramUser" VARCHAR(255),
    "instagramKey" VARCHAR(255),
    "tokenAPI" TEXT,
    "wabaBSP" VARCHAR(255),
    "tokenHook" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "fbPageId" TEXT,
    "fbObject" JSONB,
    "farewellMessage" TEXT,
    "chatFlowId" INTEGER,
    "chatgptPrompt" TEXT,
    "wordList" TEXT DEFAULT 'disabled',
    "profilePic" TEXT NOT NULL DEFAULT 'disabled',
    "assistantId" TEXT DEFAULT 'assistantId-openAI',
    "wabaId" TEXT DEFAULT '',
    "bmToken" TEXT DEFAULT '',
    "typebotRestart" TEXT DEFAULT '',
    "typebotOff" TEXT DEFAULT '',
    "typebotName" TEXT DEFAULT '',
    "typebotUrl" TEXT DEFAULT '',
    "chatgptApiKey" TEXT DEFAULT '',
    "chatgptOrganizationId" TEXT DEFAULT '',
    "chatgptOff" TEXT DEFAULT '',
    "dialogflowJsonFilename" TEXT DEFAULT '',
    "dialogflowProjectId" TEXT DEFAULT '',
    "dialogflowLanguage" TEXT DEFAULT '',
    "dialogflowOff" TEXT DEFAULT '',
    "dialogflowJson" TEXT DEFAULT '',
    "sendEvaluation" TEXT DEFAULT 'disabled',
    "wppUser" TEXT,
    "wppPass" TEXT,
    "userId" INTEGER,
    "queueId" INTEGER,
    "isButton" TEXT DEFAULT 'enabled',
    "proxyUrl" TEXT,
    "proxyUser" TEXT,
    "proxyPass" TEXT,
    "webversion" TEXT,
    "remotePath" TEXT,
    "selfDistribute" TEXT DEFAULT 'disabled',
    "wabaVersion" TEXT DEFAULT '',
    "queueIdImportMessages" INTEGER,
    "importMessages" BOOLEAN DEFAULT false,
    "importOldMessages" TEXT,
    "importRecentMessages" TEXT,
    "statusImportMessages" VARCHAR(255),
    "closedTicketsPostImported" BOOLEAN,
    "importOldMessagesGroups" BOOLEAN,
    "transcribeAudio" VARCHAR(255) NOT NULL DEFAULT 'disabled',
    "transcribeAudioJson" JSONB,
    "n8nUrl" TEXT DEFAULT '',
    "destroyMessage" TEXT DEFAULT 'disabled',
    "difyUrl" VARCHAR(255),
    "difyType" VARCHAR(255),
    "difyKey" VARCHAR(255),
    "difyOff" VARCHAR(255),
    "difyRestart" VARCHAR(255),
    "birthdayDate" VARCHAR(255) NOT NULL DEFAULT 'disabled',
    "birthdayDateMessage" TEXT,
    "wavoipToken" TEXT,
    "typebotUnknowMessage" TEXT,

    CONSTRAINT "Whatsapps_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WordLists" (
    "id" SERIAL NOT NULL,
    "groupId" VARCHAR(255) NOT NULL,
    "word" TEXT NOT NULL,
    "userId" INTEGER,
    "tenantId" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "WordLists_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "mass_disposition" (
    "id" SERIAL NOT NULL,
    "whatsappId" INTEGER NOT NULL,
    "whatsappType" VARCHAR(255) NOT NULL,
    "arrayNumbers" JSONB NOT NULL,
    "body" VARCHAR(255) NOT NULL,
    "sendType" VARCHAR(255) NOT NULL,
    "idFront" UUID NOT NULL,
    "max" INTEGER NOT NULL,
    "min" INTEGER NOT NULL,
    "groups" BOOLEAN NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "mediaType" VARCHAR(255),
    "mediaUrl" VARCHAR(255),
    "ticketId" INTEGER,
    "fromMe" BOOLEAN NOT NULL DEFAULT false,
    "isDeleted" BOOLEAN NOT NULL DEFAULT false,
    "contactId" INTEGER,
    "quotedMsgId" VARCHAR(255),
    "userId" INTEGER,
    "scheduleDate" TIMESTAMPTZ(6),
    "messageId" VARCHAR(255),
    "status" VARCHAR(255),
    "wabamediaId" VARCHAR(255),
    "tenantId" INTEGER,
    "reaction" VARCHAR(255),
    "reactionFromMe" VARCHAR(255),
    "edition" VARCHAR(255),
    "mediaLocal" VARCHAR(255),
    "mediaLocalDescription" VARCHAR(255),

    CONSTRAINT "mass_disposition_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DeletePermissions" (
    "id" SERIAL NOT NULL,
    "userId" INTEGER,
    "canDeleteMessages" BOOLEAN,
    "createdAt" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "DeletePermissions_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "contactcustomfields_contactid_idx" ON "ContactCustomFields"("contactId");

-- CreateIndex
CREATE INDEX "contacttags_contactid_idx" ON "ContactTags"("contactId");

-- CreateIndex
CREATE INDEX "idx_contactTag_contact_id" ON "ContactTags"("contactId");

-- CreateIndex
CREATE INDEX "idx_contactTag_tagId" ON "ContactTags"("tagId");

-- CreateIndex
CREATE INDEX "idx_contactTag_tag_id" ON "ContactTags"("tagId");

-- CreateIndex
CREATE INDEX "contactwallets_contactid_idx" ON "ContactWallets"("contactId");

-- CreateIndex
CREATE INDEX "idx_contactwallets_wallet_contact" ON "ContactWallets"("walletId", "contactId");

-- CreateIndex
CREATE INDEX "idx_contact_id" ON "Contacts"("id");

-- CreateIndex
CREATE INDEX "idx_contact_name" ON "Contacts"("name");

-- CreateIndex
CREATE INDEX "idx_contact_number" ON "Contacts"("number");

-- CreateIndex
CREATE INDEX "idx_contact_tenant_id" ON "Contacts"("tenantId");

-- CreateIndex
CREATE INDEX "idx_contacts_tenant" ON "Contacts"("tenantId");

-- CreateIndex
CREATE UNIQUE INDEX "contacts_number_tenantid" ON "Contacts"("number", "tenantId");

-- CreateIndex
CREATE INDEX "idx_Messages_contact_id" ON "Messages"("contactId");

-- CreateIndex
CREATE INDEX "idx_message_quoted_id" ON "Messages"("quotedMsgId");

-- CreateIndex
CREATE INDEX "idx_message_tenant_id" ON "Messages"("tenantId");

-- CreateIndex
CREATE INDEX "idx_message_ticket_id" ON "Messages"("ticketId");

-- CreateIndex
CREATE INDEX "messages_fromme_del_sched_idx" ON "Messages"("fromMe", "isDeleted", "status", "messageId", "scheduleDate");

-- CreateIndex
CREATE UNIQUE INDEX "Permissions_name_key" ON "Permissions"("name");

-- CreateIndex
CREATE INDEX "idx_queues_id" ON "Queues"("id");

-- CreateIndex
CREATE UNIQUE INDEX "Settings_id_key" ON "Settings"("id");

-- CreateIndex
CREATE UNIQUE INDEX "unique_constraint_tag_tenant" ON "Tags"("tag", "tenantId");

-- CreateIndex
CREATE INDEX "idx_ticket_contact_id" ON "Tickets"("contactId");

-- CreateIndex
CREATE INDEX "idx_ticket_id" ON "Tickets"("id");

-- CreateIndex
CREATE INDEX "idx_ticket_queue_id" ON "Tickets"("queueId");

-- CreateIndex
CREATE INDEX "idx_ticket_status" ON "Tickets"("status");

-- CreateIndex
CREATE INDEX "idx_ticket_tenant_id" ON "Tickets"("tenantId");

-- CreateIndex
CREATE INDEX "idx_ticket_user_id" ON "Tickets"("userId");

-- CreateIndex
CREATE INDEX "idx_ticket_whatsapp_id" ON "Tickets"("whatsappId");

-- CreateIndex
CREATE INDEX "idx_tickets_combined" ON "Tickets"("tenantId", "status", "queueId", "userId", "contactId", "whatsappId");

-- CreateIndex
CREATE INDEX "idx_tickets_isgroup_unread" ON "Tickets"("isGroup", "unreadMessages");

-- CreateIndex
CREATE INDEX "idx_tickets_tenant_status" ON "Tickets"("tenantId", "status");

-- CreateIndex
CREATE INDEX "idx_tickets_tenantid_status" ON "Tickets"("tenantId", "status");

-- CreateIndex
CREATE INDEX "tickets_ten_wha_id_cha_idx" ON "Tickets"("tenantId", "whatsappId", "channel");

-- CreateIndex
CREATE UNIQUE INDEX "Users_email_key" ON "Users"("email");

-- CreateIndex
CREATE INDEX "idx_users_id" ON "Users"("id");

-- CreateIndex
CREATE INDEX "usersqueues_user_query_id_idx" ON "UsersQueues"("userId", "queueId");

-- CreateIndex
CREATE INDEX "usersqueues_userid_idx" ON "UsersQueues"("userId");

-- CreateIndex
CREATE UNIQUE INDEX "Whatsapps_name_key" ON "Whatsapps"("name");

-- AddForeignKey
ALTER TABLE "ApiConfigs" ADD CONSTRAINT "ApiConfigs_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "Whatsapps"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ApiConfigs" ADD CONSTRAINT "ApiConfigs_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ApiConfigs" ADD CONSTRAINT "ApiConfigs_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ApiMessages" ADD CONSTRAINT "ApiMessages_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "Whatsapps"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ApiMessages" ADD CONSTRAINT "ApiMessages_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AutoReply" ADD CONSTRAINT "AutoReply_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AutoReply" ADD CONSTRAINT "AutoReply_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AutoReplyLogs" ADD CONSTRAINT "AutoReplyLogs_contactId_fkey" FOREIGN KEY ("contactId") REFERENCES "Contacts"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AutoReplyLogs" ADD CONSTRAINT "AutoReplyLogs_ticketId_fkey" FOREIGN KEY ("ticketId") REFERENCES "Tickets"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BanLists" ADD CONSTRAINT "BanLists_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BanLists" ADD CONSTRAINT "BanLists_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CampaignContacts" ADD CONSTRAINT "CampaignContacts_campaignId_fkey" FOREIGN KEY ("campaignId") REFERENCES "Campaigns"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CampaignContacts" ADD CONSTRAINT "CampaignContacts_contactId_fkey" FOREIGN KEY ("contactId") REFERENCES "Contacts"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Campaigns" ADD CONSTRAINT "Campaigns_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "Whatsapps"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Campaigns" ADD CONSTRAINT "Campaigns_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Campaigns" ADD CONSTRAINT "Campaigns_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ChatFlow" ADD CONSTRAINT "ChatFlow_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ChatFlow" ADD CONSTRAINT "ChatFlow_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContactCustomFields" ADD CONSTRAINT "ContactCustomFields_contactId_fkey" FOREIGN KEY ("contactId") REFERENCES "Contacts"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContactTags" ADD CONSTRAINT "ContactTags_contactId_fkey" FOREIGN KEY ("contactId") REFERENCES "Contacts"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContactTags" ADD CONSTRAINT "ContactTags_tagId_fkey" FOREIGN KEY ("tagId") REFERENCES "Tags"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContactTags" ADD CONSTRAINT "ContactTags_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContactWallets" ADD CONSTRAINT "ContactWallets_contactId_fkey" FOREIGN KEY ("contactId") REFERENCES "Contacts"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContactWallets" ADD CONSTRAINT "ContactWallets_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContactWallets" ADD CONSTRAINT "ContactWallets_walletId_fkey" FOREIGN KEY ("walletId") REFERENCES "Users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Contacts" ADD CONSTRAINT "Contacts_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FarewellMessages" ADD CONSTRAINT "FarewellMessages_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FarewellMessages" ADD CONSTRAINT "FarewellMessages_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FarewellPrivateMessages" ADD CONSTRAINT "FarewellPrivateMessages_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FarewellPrivateMessages" ADD CONSTRAINT "FarewellPrivateMessages_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FastReply" ADD CONSTRAINT "FastReply_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FastReply" ADD CONSTRAINT "FastReply_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GhostLists" ADD CONSTRAINT "GhostLists_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GhostLists" ADD CONSTRAINT "GhostLists_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GreetingMessages" ADD CONSTRAINT "GreetingMessages_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GreetingMessages" ADD CONSTRAINT "GreetingMessages_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GroupLinkLists" ADD CONSTRAINT "GroupLinkLists_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GroupLinkLists" ADD CONSTRAINT "GroupLinkLists_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GroupMessages" ADD CONSTRAINT "GroupMessages_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GroupMessages" ADD CONSTRAINT "GroupMessages_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Kanbans" ADD CONSTRAINT "Kanbans_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "LogTickets" ADD CONSTRAINT "LogTickets_queueId_fkey" FOREIGN KEY ("queueId") REFERENCES "Queues"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "LogTickets" ADD CONSTRAINT "LogTickets_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "LogTickets" ADD CONSTRAINT "LogTickets_ticketId_fkey" FOREIGN KEY ("ticketId") REFERENCES "Tickets"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "LogTickets" ADD CONSTRAINT "LogTickets_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MessageUpserts" ADD CONSTRAINT "MessageUpserts_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MessageUpserts" ADD CONSTRAINT "MessageUpserts_ticketId_fkey" FOREIGN KEY ("ticketId") REFERENCES "Tickets"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MessageUpserts" ADD CONSTRAINT "MessageUpserts_whatsappId_fkey" FOREIGN KEY ("whatsappId") REFERENCES "Whatsapps"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Messages" ADD CONSTRAINT "Messages_contactId_fkey" FOREIGN KEY ("contactId") REFERENCES "Contacts"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Messages" ADD CONSTRAINT "Messages_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Messages" ADD CONSTRAINT "Messages_ticketId_fkey" FOREIGN KEY ("ticketId") REFERENCES "Tickets"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Messages" ADD CONSTRAINT "Messages_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MessagesOffLine" ADD CONSTRAINT "MessagesOffLine_contactId_fkey" FOREIGN KEY ("contactId") REFERENCES "Contacts"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MessagesOffLine" ADD CONSTRAINT "MessagesOffLine_quotedMsgId_fkey" FOREIGN KEY ("quotedMsgId") REFERENCES "Messages"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MessagesOffLine" ADD CONSTRAINT "MessagesOffLine_ticketId_fkey" FOREIGN KEY ("ticketId") REFERENCES "Tickets"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MessagesOffLine" ADD CONSTRAINT "MessagesOffLine_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Notifications" ADD CONSTRAINT "Notifications_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Notifications" ADD CONSTRAINT "Notifications_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ParticipantsLists" ADD CONSTRAINT "ParticipantsLists_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ParticipantsLists" ADD CONSTRAINT "ParticipantsLists_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PrivateMessage" ADD CONSTRAINT "PrivateMessage_groupId_fkey" FOREIGN KEY ("groupId") REFERENCES "GroupMessages"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PrivateMessage" ADD CONSTRAINT "PrivateMessage_receiverId_fkey" FOREIGN KEY ("receiverId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PrivateMessage" ADD CONSTRAINT "PrivateMessage_senderId_fkey" FOREIGN KEY ("senderId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PrivateMessage" ADD CONSTRAINT "PrivateMessage_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Queues" ADD CONSTRAINT "Queues_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Queues" ADD CONSTRAINT "Queues_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ReadPrivateMessageGroups" ADD CONSTRAINT "ReadPrivateMessageGroups_internalMessageId_fkey" FOREIGN KEY ("internalMessageId") REFERENCES "PrivateMessage"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ReadPrivateMessageGroups" ADD CONSTRAINT "ReadPrivateMessageGroups_userGroupId_fkey" FOREIGN KEY ("userGroupId") REFERENCES "UsersPrivateGroups"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StepsReply" ADD CONSTRAINT "StepsReply_idAutoReply_fkey" FOREIGN KEY ("idAutoReply") REFERENCES "AutoReply"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StepsReply" ADD CONSTRAINT "StepsReply_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StepsReplyActions" ADD CONSTRAINT "StepsReplyActions_nextStep_fkey" FOREIGN KEY ("nextStepId") REFERENCES "StepsReply"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StepsReplyActions" ADD CONSTRAINT "StepsReplyActions_queueId_fkey" FOREIGN KEY ("queueId") REFERENCES "Queues"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StepsReplyActions" ADD CONSTRAINT "StepsReplyActions_stepReplyId_fkey" FOREIGN KEY ("stepReplyId") REFERENCES "StepsReply"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StepsReplyActions" ADD CONSTRAINT "StepsReplyActions_userIdDestination_fkey" FOREIGN KEY ("userIdDestination") REFERENCES "Users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StepsReplyActions" ADD CONSTRAINT "StepsReplyActions_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Tags" ADD CONSTRAINT "Tags_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Tags" ADD CONSTRAINT "Tags_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TenantApis" ADD CONSTRAINT "TenantApis_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Tenants" ADD CONSTRAINT "Tenants_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "Users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TicketEvaluations" ADD CONSTRAINT "TicketEvaluations_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TicketEvaluations" ADD CONSTRAINT "TicketEvaluations_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TicketNotes" ADD CONSTRAINT "TicketNotes_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TicketNotes" ADD CONSTRAINT "TicketNotes_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TicketProtocols" ADD CONSTRAINT "TicketProtocols_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TicketProtocols" ADD CONSTRAINT "TicketProtocols_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Tickets" ADD CONSTRAINT "Tickets_contactId_fkey" FOREIGN KEY ("contactId") REFERENCES "Contacts"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Tickets" ADD CONSTRAINT "Tickets_queueId_fkey" FOREIGN KEY ("queueId") REFERENCES "Queues"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Tickets" ADD CONSTRAINT "Tickets_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Tickets" ADD CONSTRAINT "Tickets_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Tickets" ADD CONSTRAINT "Tickets_whatsappId_fkey" FOREIGN KEY ("whatsappId") REFERENCES "Whatsapps"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TodoLists" ADD CONSTRAINT "TodoLists_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TodoLists" ADD CONSTRAINT "TodoLists_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserMessagesLog" ADD CONSTRAINT "UserMessagesLog_ticketId_fkey" FOREIGN KEY ("ticketId") REFERENCES "Tickets"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserMessagesLog" ADD CONSTRAINT "UserMessagesLog_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserPermissions" ADD CONSTRAINT "UserPermissions_permissionId_fkey" FOREIGN KEY ("permissionId") REFERENCES "Permissions"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserPermissions" ADD CONSTRAINT "UserPermissions_usersId_fkey" FOREIGN KEY ("usersId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Users" ADD CONSTRAINT "Users_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UsersPrivateGroups" ADD CONSTRAINT "UsersPrivateGroups_groupId_fkey" FOREIGN KEY ("groupId") REFERENCES "GroupMessages"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UsersPrivateGroups" ADD CONSTRAINT "UsersPrivateGroups_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UsersQueues" ADD CONSTRAINT "UsersQueues_queueId_fkey" FOREIGN KEY ("queueId") REFERENCES "Queues"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UsersQueues" ADD CONSTRAINT "UsersQueues_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Whatsapps" ADD CONSTRAINT "Whatsapps_chatFlowId_fkey" FOREIGN KEY ("chatFlowId") REFERENCES "ChatFlow"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Whatsapps" ADD CONSTRAINT "Whatsapps_queueIdImportMessages_fkey" FOREIGN KEY ("queueIdImportMessages") REFERENCES "Queues"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Whatsapps" ADD CONSTRAINT "Whatsapps_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WordLists" ADD CONSTRAINT "WordLists_tenantId_fkey" FOREIGN KEY ("tenantId") REFERENCES "Tenants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WordLists" ADD CONSTRAINT "WordLists_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

