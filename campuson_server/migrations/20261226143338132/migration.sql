BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "campus" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "shortName" text NOT NULL,
    "city" text NOT NULL,
    "approvedEmailDomains" json NOT NULL,
    "locations" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "campus_short_name_idx" ON "campus" USING btree ("shortName");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "campus_match" (
    "id" bigserial PRIMARY KEY,
    "campusId" bigint NOT NULL,
    "requestId" bigint NOT NULL,
    "offerId" bigint NOT NULL,
    "offerOwnerId" bigint NOT NULL,
    "requesterId" bigint NOT NULL,
    "score" double precision NOT NULL,
    "matchReasons" json NOT NULL,
    "status" text NOT NULL,
    "conversationId" bigint,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "match_request_offer_idx" ON "campus_match" USING btree ("requestId", "offerId");
CREATE INDEX "match_campus_requester_idx" ON "campus_match" USING btree ("campusId", "requesterId");
CREATE INDEX "match_campus_owner_idx" ON "campus_match" USING btree ("campusId", "offerOwnerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "campus_membership" (
    "id" bigserial PRIMARY KEY,
    "studentId" bigint NOT NULL,
    "campusId" bigint NOT NULL,
    "verificationStatus" text NOT NULL,
    "verifiedDomain" text NOT NULL,
    "joinedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "membership_student_campus_idx" ON "campus_membership" USING btree ("studentId", "campusId");
CREATE INDEX "membership_campus_idx" ON "campus_membership" USING btree ("campusId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "campus_notification" (
    "id" bigserial PRIMARY KEY,
    "recipientId" bigint NOT NULL,
    "campusId" bigint NOT NULL,
    "type" text NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "relatedEntityType" text NOT NULL,
    "relatedEntityId" bigint NOT NULL,
    "isRead" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "notif_recipient_read_idx" ON "campus_notification" USING btree ("recipientId", "isRead", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "campus_request" (
    "id" bigserial PRIMARY KEY,
    "campusId" bigint NOT NULL,
    "creatorId" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "category" text NOT NULL,
    "intent" text NOT NULL,
    "itemKeywords" json NOT NULL,
    "location" text NOT NULL,
    "urgency" text NOT NULL,
    "requiredBy" timestamp without time zone NOT NULL,
    "returnBy" timestamp without time zone,
    "expiresAt" timestamp without time zone NOT NULL,
    "imageUrl" text,
    "status" text NOT NULL,
    "acceptedMatchId" bigint,
    "isSeeded" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "request_campus_status_exp_idx" ON "campus_request" USING btree ("campusId", "status", "expiresAt");
CREATE INDEX "request_creator_idx" ON "campus_request" USING btree ("creatorId");
CREATE INDEX "request_campus_cat_idx" ON "campus_request" USING btree ("campusId", "category");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "conversation" (
    "id" bigserial PRIMARY KEY,
    "campusId" bigint NOT NULL,
    "participantOneId" bigint NOT NULL,
    "participantTwoId" bigint NOT NULL,
    "contextType" text,
    "contextEntityId" bigint,
    "contextTitle" text,
    "lastMessageText" text,
    "lastMessageAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "conv_pair_idx" ON "conversation" USING btree ("campusId", "participantOneId", "participantTwoId");
CREATE INDEX "conv_last_msg_idx" ON "conversation" USING btree ("lastMessageAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "conversation_member" (
    "id" bigserial PRIMARY KEY,
    "conversationId" bigint NOT NULL,
    "studentId" bigint NOT NULL,
    "unreadCount" bigint NOT NULL DEFAULT 0,
    "lastReadAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "conv_member_unique_idx" ON "conversation_member" USING btree ("conversationId", "studentId");
CREATE INDEX "conv_member_student_idx" ON "conversation_member" USING btree ("studentId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "lost_found_post" (
    "id" bigserial PRIMARY KEY,
    "campusId" bigint NOT NULL,
    "creatorId" bigint NOT NULL,
    "type" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "location" text NOT NULL,
    "occurredAt" timestamp without time zone NOT NULL,
    "keywords" json NOT NULL,
    "imageUrl" text,
    "status" text NOT NULL,
    "isSeeded" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "lost_found_campus_type_idx" ON "lost_found_post" USING btree ("campusId", "type", "status");
CREATE INDEX "lost_found_creator_idx" ON "lost_found_post" USING btree ("creatorId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "marketplace_offer" (
    "id" bigserial PRIMARY KEY,
    "campusId" bigint NOT NULL,
    "ownerId" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "category" text NOT NULL,
    "offerType" text NOT NULL,
    "price" double precision,
    "condition" text NOT NULL,
    "location" text NOT NULL,
    "keywords" json NOT NULL,
    "availableFrom" timestamp without time zone NOT NULL,
    "availableUntil" timestamp without time zone,
    "imageUrl" text,
    "status" text NOT NULL,
    "isSeeded" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "offer_campus_status_cat_idx" ON "marketplace_offer" USING btree ("campusId", "status", "category");
CREATE INDEX "offer_owner_idx" ON "marketplace_offer" USING btree ("ownerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "message" (
    "id" bigserial PRIMARY KEY,
    "conversationId" bigint NOT NULL,
    "senderId" bigint NOT NULL,
    "text" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "message_conv_created_idx" ON "message" USING btree ("conversationId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "student_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "campusId" bigint,
    "email" text NOT NULL,
    "name" text NOT NULL,
    "department" text NOT NULL,
    "year" bigint NOT NULL,
    "bio" text,
    "avatarUrl" text,
    "completedExchanges" bigint NOT NULL DEFAULT 0,
    "isDemoAccount" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "student_auth_user_idx" ON "student_profile" USING btree ("authUserId");
CREATE INDEX "student_campus_idx" ON "student_profile" USING btree ("campusId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "campus_match"
    ADD CONSTRAINT "campus_match_fk_0"
    FOREIGN KEY("campusId")
    REFERENCES "campus"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "campus_match"
    ADD CONSTRAINT "campus_match_fk_1"
    FOREIGN KEY("requestId")
    REFERENCES "campus_request"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "campus_match"
    ADD CONSTRAINT "campus_match_fk_2"
    FOREIGN KEY("offerId")
    REFERENCES "marketplace_offer"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "campus_match"
    ADD CONSTRAINT "campus_match_fk_3"
    FOREIGN KEY("offerOwnerId")
    REFERENCES "student_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "campus_match"
    ADD CONSTRAINT "campus_match_fk_4"
    FOREIGN KEY("requesterId")
    REFERENCES "student_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "campus_membership"
    ADD CONSTRAINT "campus_membership_fk_0"
    FOREIGN KEY("studentId")
    REFERENCES "student_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "campus_membership"
    ADD CONSTRAINT "campus_membership_fk_1"
    FOREIGN KEY("campusId")
    REFERENCES "campus"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "campus_notification"
    ADD CONSTRAINT "campus_notification_fk_0"
    FOREIGN KEY("recipientId")
    REFERENCES "student_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "campus_notification"
    ADD CONSTRAINT "campus_notification_fk_1"
    FOREIGN KEY("campusId")
    REFERENCES "campus"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "campus_request"
    ADD CONSTRAINT "campus_request_fk_0"
    FOREIGN KEY("campusId")
    REFERENCES "campus"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "campus_request"
    ADD CONSTRAINT "campus_request_fk_1"
    FOREIGN KEY("creatorId")
    REFERENCES "student_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "conversation"
    ADD CONSTRAINT "conversation_fk_0"
    FOREIGN KEY("campusId")
    REFERENCES "campus"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "conversation"
    ADD CONSTRAINT "conversation_fk_1"
    FOREIGN KEY("participantOneId")
    REFERENCES "student_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "conversation"
    ADD CONSTRAINT "conversation_fk_2"
    FOREIGN KEY("participantTwoId")
    REFERENCES "student_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "conversation_member"
    ADD CONSTRAINT "conversation_member_fk_0"
    FOREIGN KEY("conversationId")
    REFERENCES "conversation"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "conversation_member"
    ADD CONSTRAINT "conversation_member_fk_1"
    FOREIGN KEY("studentId")
    REFERENCES "student_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "lost_found_post"
    ADD CONSTRAINT "lost_found_post_fk_0"
    FOREIGN KEY("campusId")
    REFERENCES "campus"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "lost_found_post"
    ADD CONSTRAINT "lost_found_post_fk_1"
    FOREIGN KEY("creatorId")
    REFERENCES "student_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "marketplace_offer"
    ADD CONSTRAINT "marketplace_offer_fk_0"
    FOREIGN KEY("campusId")
    REFERENCES "campus"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "marketplace_offer"
    ADD CONSTRAINT "marketplace_offer_fk_1"
    FOREIGN KEY("ownerId")
    REFERENCES "student_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "message"
    ADD CONSTRAINT "message_fk_0"
    FOREIGN KEY("conversationId")
    REFERENCES "conversation"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "message"
    ADD CONSTRAINT "message_fk_1"
    FOREIGN KEY("senderId")
    REFERENCES "student_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "student_profile"
    ADD CONSTRAINT "student_profile_fk_0"
    FOREIGN KEY("campusId")
    REFERENCES "campus"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR campuson
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('campuson', '20261226143338132', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261226143338132', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
