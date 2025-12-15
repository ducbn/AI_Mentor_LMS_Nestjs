-- CreateEnum
CREATE TYPE "EmployeeCompetencyStatusEnum" AS ENUM ('TO_LEARN', 'ON_GOING', 'PASSED', 'UNENROLLED');

-- CreateEnum
CREATE TYPE "EEmployeeLevelStatus" AS ENUM ('TO_LEARN', 'ON_GOING', 'PASSED', 'UNENROLLED');

-- CreateEnum
CREATE TYPE "EmployeeProgramStatusEnum" AS ENUM ('TO_LEARN', 'ON_GOING', 'PASSED', 'FAILED');

-- CreateEnum
CREATE TYPE "EProgramStatus" AS ENUM ('draft', 'pending', 'running', 'pause', 'stop', 'completed');

-- CreateEnum
CREATE TYPE "EProgramType" AS ENUM ('CAREER_PATH_ENTRANCE', 'CAREER_PATH_DAILY', 'CAREER_PATH_FINAL');

-- CreateEnum
CREATE TYPE "EQuestionType" AS ENUM ('multipleChoice', 'yesNo', 'optionChoice', 'text', 'tick');

-- CreateEnum
CREATE TYPE "EQuizType" AS ENUM ('CAREER_PATH_ENTRANCE', 'CAREER_PATH_DAILY', 'CAREER_PATH_FINAL', 'SEASONAL_DAILY', 'SEASONAL_EXTRA', 'MEMO_EXTRA');

-- CreateEnum
CREATE TYPE "FileStatus" AS ENUM ('INPROGRESS', 'SUCCESS', 'FAIL');

-- CreateEnum
CREATE TYPE "MemoContentType" AS ENUM ('TEXT', 'IMAGE', 'VIDEO');

-- CreateEnum
CREATE TYPE "ChatSessionType" AS ENUM ('GENERAL_MENTOR', 'COURSE_SUPPORT', 'HR_POLICY');

-- CreateEnum
CREATE TYPE "ChatRole" AS ENUM ('USER', 'ASSISTANT', 'SYSTEM');

-- CreateEnum
CREATE TYPE "NotificationType" AS ENUM ('SYSTEM', 'LEARNING_REMINDER', 'NEW_ARTICLE', 'QUIZ_RESULT');

-- CreateEnum
CREATE TYPE "XpSourceType" AS ENUM ('QUIZ_COMPLETION', 'PROGRAM_COMPLETION', 'DAILY_LOGIN', 'BADGE_AWARDED', 'MANUAL_ADJUSTMENT');

-- CreateTable
CREATE TABLE "department" (
    "id" CHAR(32) NOT NULL,
    "code_name" VARCHAR(255) NOT NULL,
    "display_name" VARCHAR(255) NOT NULL,
    "tenant_id" CHAR(32) NOT NULL,
    "updated_at" TIMESTAMP(6) NOT NULL,
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "department_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "branches_departments" (
    "id" BIGSERIAL NOT NULL,
    "branch_id" CHAR(32) NOT NULL,
    "department_id" CHAR(32) NOT NULL,

    CONSTRAINT "branches_departments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "branches" (
    "id" CHAR(32) NOT NULL,
    "code" VARCHAR(50) NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "status" VARCHAR(50) NOT NULL,
    "region_id" CHAR(32) NOT NULL,
    "tenant_id" CHAR(32) NOT NULL,
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL,
    "deleted_at" TIMESTAMP(6),

    CONSTRAINT "branches_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "regions" (
    "id" CHAR(32) NOT NULL,
    "code" VARCHAR(50) NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "tenant_id" CHAR(32) NOT NULL,
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL,
    "deleted_at" TIMESTAMP(6),

    CONSTRAINT "regions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_flag_featureflag" (
    "id" CHAR(32) NOT NULL,
    "name" VARCHAR(36),
    "status" BOOLEAN NOT NULL,
    "description" TEXT,

    CONSTRAINT "feature_flag_featureflag_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "mobile_version" (
    "id" CHAR(32) NOT NULL,
    "name" VARCHAR(150) NOT NULL,
    "version_code" INTEGER NOT NULL,
    "is_force_update" BOOLEAN NOT NULL,
    "message" VARCHAR(150),
    "min_version_code" VARCHAR(150),
    "created_at" TIMESTAMP(6) NOT NULL,

    CONSTRAINT "mobile_version_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "users_user" (
    "id" CHAR(32) NOT NULL,
    "role_id" CHAR(32) NOT NULL,
    "password" VARCHAR(128) NOT NULL,
    "last_login" TIMESTAMP(6),
    "last_name" VARCHAR(150) NOT NULL,
    "is_active" BOOLEAN NOT NULL,
    "date_joined" TIMESTAMP(6) NOT NULL,
    "email" VARCHAR(254) NOT NULL,
    "is_email_verified" BOOLEAN NOT NULL DEFAULT false,
    "is_two_factor_enabled" BOOLEAN NOT NULL DEFAULT false,
    "two_factor_secret" TEXT,

    CONSTRAINT "users_user_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Role" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,

    CONSTRAINT "Role_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "auth_permissions" (
    "id" TEXT NOT NULL,
    "action" TEXT NOT NULL,
    "description" TEXT,

    CONSTRAINT "auth_permissions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "auth_login_history" (
    "id" BIGSERIAL NOT NULL,
    "user_id" CHAR(32) NOT NULL,
    "ip_address" VARCHAR(45),
    "user_agent" TEXT,
    "status" TEXT NOT NULL DEFAULT 'SUCCESS',
    "login_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "auth_login_history_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "social_accounts" (
    "id" TEXT NOT NULL,
    "provider" VARCHAR(50) NOT NULL,
    "provider_id" VARCHAR(255) NOT NULL,
    "user_id" CHAR(32) NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "social_accounts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "token_blacklist_blacklistedtoken" (
    "id" BIGSERIAL NOT NULL,
    "blacklisted_at" TIMESTAMP(6) NOT NULL,
    "token_id" BIGINT NOT NULL,

    CONSTRAINT "token_blacklist_blacklistedtoken_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "token_blacklist_outstandingtoken" (
    "id" BIGSERIAL NOT NULL,
    "token" TEXT NOT NULL,
    "created_at" TIMESTAMP(6),
    "expires_at" TIMESTAMP(6) NOT NULL,
    "user_id" CHAR(32),
    "jti" VARCHAR(255) NOT NULL,

    CONSTRAINT "token_blacklist_outstandingtoken_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tenants_tenant" (
    "id" CHAR(32) NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "description" VARCHAR(100) NOT NULL,
    "created_at" DATE NOT NULL,
    "metadata" JSONB,
    "code_name" VARCHAR(100) NOT NULL,

    CONSTRAINT "tenants_tenant_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tenants_tenantsetting" (
    "id" CHAR(32) NOT NULL,
    "ai_configs" JSONB,
    "mobile_configs" JSONB,
    "tenant_id" CHAR(32) NOT NULL,

    CONSTRAINT "tenants_tenantsetting_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "users_employee" (
    "id" CHAR(32) NOT NULL,
    "tenant_id" CHAR(32) NOT NULL,
    "user_id" CHAR(32) NOT NULL,
    "role" VARCHAR(36) NOT NULL,
    "inside" VARCHAR(255),
    "active" BOOLEAN NOT NULL,
    "level_id" CHAR(32),
    "billable" BOOLEAN NOT NULL,
    "metadata" JSONB,
    "total_xp" INTEGER NOT NULL DEFAULT 0,
    "current_coins" INTEGER NOT NULL DEFAULT 0,
    "gamification_level" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "users_employee_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "users_employee_departments" (
    "id" BIGSERIAL NOT NULL,
    "employee_id" CHAR(32) NOT NULL,
    "department_id" CHAR(32) NOT NULL,

    CONSTRAINT "users_employee_departments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "employee_status_logs" (
    "id" CHAR(32) NOT NULL,
    "to_status" VARCHAR(10) NOT NULL,
    "created_at" TIMESTAMP(6) NOT NULL,
    "created_by" CHAR(32),
    "employee_id" CHAR(32) NOT NULL,
    "tenant_id" CHAR(32) NOT NULL,

    CONSTRAINT "employee_status_logs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "employee_competency" (
    "id" BIGSERIAL NOT NULL,
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL,
    "deleted_at" TIMESTAMP(6),
    "competency_id" CHAR(32) NOT NULL,
    "created_by" CHAR(32),
    "employee_id" CHAR(32) NOT NULL,
    "tenant_id" CHAR(32) NOT NULL,
    "updated_by" CHAR(32),
    "status" "EmployeeCompetencyStatusEnum" NOT NULL DEFAULT 'TO_LEARN',

    CONSTRAINT "employee_competency_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "employee_level" (
    "id" BIGSERIAL NOT NULL,
    "status" "EEmployeeLevelStatus" NOT NULL DEFAULT 'TO_LEARN',
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL,
    "employee_id" CHAR(32) NOT NULL,
    "level_id" CHAR(32) NOT NULL,

    CONSTRAINT "employee_level_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "employee_program" (
    "id" BIGSERIAL NOT NULL,
    "status" "EmployeeProgramStatusEnum" NOT NULL DEFAULT 'TO_LEARN',
    "deleted_at" TIMESTAMP(6),
    "employee_id" CHAR(32) NOT NULL,
    "program_id" CHAR(32) NOT NULL,

    CONSTRAINT "employee_program_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "employee_topic_scores" (
    "employee_id" TEXT NOT NULL,
    "topic_id" TEXT NOT NULL,
    "score" DOUBLE PRECISION NOT NULL,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "tenant_id" TEXT NOT NULL,
    "question_number" INTEGER NOT NULL,
    "accuracy" DOUBLE PRECISION NOT NULL,

    CONSTRAINT "employee_topic_scores_pkey" PRIMARY KEY ("employee_id","topic_id")
);

-- CreateTable
CREATE TABLE "employee_program_scores" (
    "id" TEXT NOT NULL,
    "employee_id" TEXT NOT NULL,
    "score" DOUBLE PRECISION NOT NULL,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "tenant_id" TEXT NOT NULL,
    "program_id" TEXT NOT NULL,

    CONSTRAINT "employee_program_scores_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "users_level" (
    "id" CHAR(32) NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "code_name" VARCHAR(255) NOT NULL,
    "created_at" DATE NOT NULL,
    "deleted_at" DATE,
    "tenant_id" CHAR(32) NOT NULL,
    "description" VARCHAR(255) NOT NULL,
    "metadata" JSONB,

    CONSTRAINT "users_level_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "users_next_level" (
    "id" BIGSERIAL NOT NULL,
    "created_at" TIMESTAMP(6) NOT NULL,
    "updated_at" TIMESTAMP(6) NOT NULL,
    "deleted_at" TIMESTAMP(6),
    "created_by" CHAR(32),
    "level_id" CHAR(32) NOT NULL,
    "next_level_id" CHAR(32) NOT NULL,
    "updated_by" CHAR(32),

    CONSTRAINT "users_next_level_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "level_competency" (
    "id" SERIAL NOT NULL,
    "competency_id" CHAR(32) NOT NULL,
    "level_id" CHAR(32) NOT NULL,

    CONSTRAINT "level_competency_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "articles_article" (
    "id" CHAR(32) NOT NULL,
    "name" VARCHAR(256) NOT NULL,
    "image_url" VARCHAR(1024),
    "content" TEXT NOT NULL,
    "status" VARCHAR(36) NOT NULL,
    "sending_time" TIMESTAMP(6),
    "created_at" TIMESTAMP(6) NOT NULL,
    "employee_only" BOOLEAN NOT NULL,
    "tenant_id" CHAR(32) NOT NULL,
    "title" VARCHAR(200) NOT NULL,
    "description" VARCHAR(1024),
    "go_to_step" VARCHAR(255) NOT NULL,
    "group_id" CHAR(32),

    CONSTRAINT "articles_article_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "articles_article_departments" (
    "id" BIGSERIAL NOT NULL,
    "article_id" CHAR(32) NOT NULL,
    "department_id" CHAR(32) NOT NULL,

    CONSTRAINT "articles_article_departments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "articles_group" (
    "id" CHAR(32) NOT NULL,
    "name" VARCHAR(256) NOT NULL,
    "description" VARCHAR(1024),
    "created_at" TIMESTAMP(6) NOT NULL,
    "department_id" CHAR(32),
    "tenant_id" CHAR(32) NOT NULL,
    "updated_at" TIMESTAMP(6) NOT NULL,
    "status" VARCHAR(36) NOT NULL,
    "publish_per_day" SMALLINT,
    "start_at" TIMESTAMP(6),

    CONSTRAINT "articles_group_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "articles_personal" (
    "id" CHAR(32) NOT NULL,
    "content" TEXT NOT NULL,
    "status" VARCHAR(36) NOT NULL,
    "sending_time" TIMESTAMP(6),
    "created_at" TIMESTAMP(6) NOT NULL,
    "update_at" TIMESTAMP(6) NOT NULL,
    "employee_id" CHAR(32) NOT NULL,
    "tenant_id" CHAR(32) NOT NULL,

    CONSTRAINT "articles_personal_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "competency" (
    "id" CHAR(32) NOT NULL,
    "name" VARCHAR(36),
    "code_name" VARCHAR(36),
    "description" TEXT,
    "rank" INTEGER NOT NULL,
    "created_at" TIMESTAMP(6) NOT NULL,
    "updated_at" TIMESTAMP(6) NOT NULL,
    "deleted_at" TIMESTAMP(6),
    "created_by" CHAR(32),
    "tenant_id" CHAR(32),
    "updated_by" CHAR(32),
    "metadata" JSONB,

    CONSTRAINT "competency_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "programs" (
    "id" CHAR(32) NOT NULL,
    "name" VARCHAR(256) NOT NULL,
    "description" VARCHAR(1024),
    "number_of_question" INTEGER NOT NULL,
    "status" "EProgramStatus" NOT NULL,
    "type" "EProgramType" NOT NULL,
    "start_time" TIMESTAMP(6),
    "end_time" TIMESTAMP(6),
    "metadata" JSONB,
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL,
    "deleted_at" TIMESTAMP(6),
    "competency_id" CHAR(32),
    "created_by" CHAR(32),
    "tenant_id" CHAR(32) NOT NULL,
    "updated_by" CHAR(32),

    CONSTRAINT "programs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "program_materials" (
    "id" TEXT NOT NULL,
    "program_id" CHAR(32) NOT NULL,
    "article_id" CHAR(32),
    "file_id" TEXT,
    "memo_id" TEXT,
    "sequence" INTEGER NOT NULL DEFAULT 0,
    "is_required" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "program_materials_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "program_department" (
    "id" BIGSERIAL NOT NULL,
    "program_id" CHAR(32) NOT NULL,
    "department_id" CHAR(32) NOT NULL,

    CONSTRAINT "program_department_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "program_prerequisite" (
    "id" BIGSERIAL NOT NULL,
    "program_id" CHAR(32) NOT NULL,
    "prerequisite_id" CHAR(32) NOT NULL,
    "sequence" INTEGER NOT NULL,
    "created_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(6) NOT NULL,
    "deleted_at" TIMESTAMP(6),

    CONSTRAINT "program_prerequisite_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "program_level" (
    "id" BIGSERIAL NOT NULL,
    "program_id" CHAR(32) NOT NULL,
    "level_id" CHAR(32) NOT NULL,

    CONSTRAINT "program_level_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "program_feedbacks" (
    "id" TEXT NOT NULL,
    "program_id" CHAR(32) NOT NULL,
    "user_id" CHAR(32) NOT NULL,
    "rating" SMALLINT NOT NULL,
    "comment" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "program_feedbacks_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "question_templates" (
    "id" TEXT NOT NULL,
    "value" TEXT NOT NULL,
    "metadata" JSONB NOT NULL,
    "fact" TEXT,
    "type" "EQuestionType" NOT NULL DEFAULT 'optionChoice',
    "tenant_id" TEXT NOT NULL,
    "deleted" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted_at" TIMESTAMPTZ,

    CONSTRAINT "question_templates_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "question_template_answers" (
    "id" TEXT NOT NULL,
    "value" TEXT NOT NULL,
    "is_correct" BOOLEAN NOT NULL,
    "question_template_id" TEXT NOT NULL,
    "tenant_id" TEXT NOT NULL,
    "deleted" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted_at" TIMESTAMPTZ,

    CONSTRAINT "question_template_answers_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "questions" (
    "id" TEXT NOT NULL,
    "value" TEXT NOT NULL,
    "metadata" JSONB NOT NULL,
    "is_user_correct" BOOLEAN NOT NULL,
    "position_in_quiz" INTEGER NOT NULL,
    "type" "EQuestionType" NOT NULL DEFAULT 'optionChoice',
    "sent_at" TIMESTAMPTZ,
    "response_time" DOUBLE PRECISION,
    "tenant_id" TEXT NOT NULL,
    "question_template_id" TEXT NOT NULL,
    "quiz_id" TEXT NOT NULL,
    "topic_id" TEXT,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "questions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "quizzes" (
    "id" TEXT NOT NULL,
    "position_question_current" INTEGER NOT NULL DEFAULT 0,
    "accuracy" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "num_question" INTEGER NOT NULL,
    "metadata" JSONB NOT NULL,
    "type" "EQuizType" NOT NULL DEFAULT 'SEASONAL_EXTRA',
    "deleted" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted_at" TIMESTAMPTZ,
    "ended_at" TIMESTAMPTZ,
    "expired_at" TIMESTAMPTZ,
    "employee_id" TEXT NOT NULL,
    "tenant_id" TEXT NOT NULL,
    "department_id" TEXT NOT NULL,
    "source_id" TEXT NOT NULL,

    CONSTRAINT "quizzes_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "question_answers" (
    "id" TEXT NOT NULL,
    "value" TEXT NOT NULL,
    "is_correct" BOOLEAN NOT NULL,
    "position" INTEGER NOT NULL,
    "question_id" TEXT NOT NULL,
    "tenant_id" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "question_answers_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "answers" (
    "id" TEXT NOT NULL,
    "value" TEXT NOT NULL,
    "question_id" TEXT NOT NULL,
    "tenant_id" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "answers_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "topics" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "threshold" SMALLINT NOT NULL DEFAULT 0,
    "min_number_question" SMALLINT NOT NULL DEFAULT 0,
    "max_number_question" SMALLINT NOT NULL DEFAULT 0,
    "tenant_id" TEXT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted_at" TIMESTAMPTZ,

    CONSTRAINT "topics_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "question_template_topic" (
    "question_template_id" TEXT NOT NULL,
    "topic_id" TEXT NOT NULL,
    "deleted" BOOLEAN NOT NULL DEFAULT false,
    "deleted_at" TIMESTAMPTZ,

    CONSTRAINT "question_template_topic_pkey" PRIMARY KEY ("question_template_id","topic_id")
);

-- CreateTable
CREATE TABLE "file" (
    "id" TEXT NOT NULL,
    "tenant_id" TEXT NOT NULL,
    "file_name" TEXT NOT NULL,
    "file_path" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "downloadable" BOOLEAN NOT NULL DEFAULT false,
    "status" "FileStatus" NOT NULL DEFAULT 'INPROGRESS',
    "reason" TEXT,
    "created_by" CHAR(32) NOT NULL,
    "updated_by" CHAR(32) NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "file_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "memos" (
    "id" TEXT NOT NULL,
    "tenant_id" TEXT NOT NULL,
    "description" TEXT,
    "chunk_id" TEXT NOT NULL,
    "metadata" JSONB NOT NULL,
    "content_type" "MemoContentType" NOT NULL DEFAULT 'TEXT',
    "created_by" TEXT,
    "updated_by" TEXT,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deleted_at" TIMESTAMPTZ,

    CONSTRAINT "memos_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "chat_sessions" (
    "id" TEXT NOT NULL,
    "title" VARCHAR(255),
    "type" "ChatSessionType" NOT NULL DEFAULT 'GENERAL_MENTOR',
    "user_id" CHAR(32) NOT NULL,
    "tenant_id" CHAR(32) NOT NULL,
    "context_data" JSONB,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "deleted_at" TIMESTAMP(3),

    CONSTRAINT "chat_sessions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "chat_messages" (
    "id" TEXT NOT NULL,
    "session_id" TEXT NOT NULL,
    "role" "ChatRole" NOT NULL,
    "content" TEXT NOT NULL,
    "sources" JSONB,
    "prompt_tokens" INTEGER,
    "completion_tokens" INTEGER,
    "processing_time" DOUBLE PRECISION,
    "is_helpful" BOOLEAN,
    "feedback" TEXT,
    "file_id" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "chat_messages_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "certificates" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "image_url" TEXT,
    "employee_id" CHAR(32) NOT NULL,
    "program_id" CHAR(32),
    "issued_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expired_at" TIMESTAMP(3),

    CONSTRAINT "certificates_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "notifications" (
    "id" TEXT NOT NULL,
    "employee_id" CHAR(32) NOT NULL,
    "title" TEXT NOT NULL,
    "body" TEXT NOT NULL,
    "type" "NotificationType" NOT NULL,
    "is_read" BOOLEAN NOT NULL DEFAULT false,
    "data" JSONB,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "notifications_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "gamification_badges" (
    "id" TEXT NOT NULL,
    "tenant_id" CHAR(32) NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT,
    "icon_url" TEXT,
    "condition" JSONB,
    "xp_reward" INTEGER NOT NULL DEFAULT 0,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "gamification_badges_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "gamification_employee_badges" (
    "id" BIGSERIAL NOT NULL,
    "employee_id" CHAR(32) NOT NULL,
    "badge_id" TEXT NOT NULL,
    "awarded_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "gamification_employee_badges_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "gamification_logs" (
    "id" BIGSERIAL NOT NULL,
    "employee_id" CHAR(32) NOT NULL,
    "amount" INTEGER NOT NULL,
    "reason" "XpSourceType" NOT NULL,
    "source_id" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "gamification_logs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "_RolePermissions" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL
);

-- CreateIndex
CREATE INDEX "department_tenant_id_idx" ON "department"("tenant_id");

-- CreateIndex
CREATE INDEX "branches_departments_department_id_idx" ON "branches_departments"("department_id");

-- CreateIndex
CREATE UNIQUE INDEX "branches_departments_branch_id_department_id_key" ON "branches_departments"("branch_id", "department_id");

-- CreateIndex
CREATE UNIQUE INDEX "branches_code_key" ON "branches"("code");

-- CreateIndex
CREATE INDEX "branches_tenant_id_idx" ON "branches"("tenant_id");

-- CreateIndex
CREATE UNIQUE INDEX "branches_region_id_code_key" ON "branches"("region_id", "code");

-- CreateIndex
CREATE UNIQUE INDEX "regions_code_key" ON "regions"("code");

-- CreateIndex
CREATE INDEX "regions_tenant_id_idx" ON "regions"("tenant_id");

-- CreateIndex
CREATE UNIQUE INDEX "users_user_email_key" ON "users_user"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Role_name_key" ON "Role"("name");

-- CreateIndex
CREATE UNIQUE INDEX "auth_permissions_action_key" ON "auth_permissions"("action");

-- CreateIndex
CREATE INDEX "auth_login_history_user_id_idx" ON "auth_login_history"("user_id");

-- CreateIndex
CREATE UNIQUE INDEX "social_accounts_provider_provider_id_key" ON "social_accounts"("provider", "provider_id");

-- CreateIndex
CREATE UNIQUE INDEX "token_blacklist_blacklistedtoken_token_id_key" ON "token_blacklist_blacklistedtoken"("token_id");

-- CreateIndex
CREATE UNIQUE INDEX "token_blacklist_outstandingtoken_jti_key" ON "token_blacklist_outstandingtoken"("jti");

-- CreateIndex
CREATE INDEX "token_blacklist_outstandingtoken_user_id_idx" ON "token_blacklist_outstandingtoken"("user_id");

-- CreateIndex
CREATE UNIQUE INDEX "tenants_tenant_code_name_key" ON "tenants_tenant"("code_name");

-- CreateIndex
CREATE UNIQUE INDEX "tenants_tenantsetting_tenant_id_key" ON "tenants_tenantsetting"("tenant_id");

-- CreateIndex
CREATE UNIQUE INDEX "users_employee_user_id_key" ON "users_employee"("user_id");

-- CreateIndex
CREATE INDEX "users_employee_level_id_idx" ON "users_employee"("level_id");

-- CreateIndex
CREATE INDEX "users_employee_role_idx" ON "users_employee"("role");

-- CreateIndex
CREATE INDEX "users_employee_tenant_id_idx" ON "users_employee"("tenant_id");

-- CreateIndex
CREATE INDEX "users_employee_departments_department_id_idx" ON "users_employee_departments"("department_id");

-- CreateIndex
CREATE UNIQUE INDEX "users_employee_departments_employee_id_department_id_key" ON "users_employee_departments"("employee_id", "department_id");

-- CreateIndex
CREATE INDEX "employee_status_logs_created_by_idx" ON "employee_status_logs"("created_by");

-- CreateIndex
CREATE INDEX "employee_status_logs_employee_id_idx" ON "employee_status_logs"("employee_id");

-- CreateIndex
CREATE INDEX "employee_status_logs_tenant_id_idx" ON "employee_status_logs"("tenant_id");

-- CreateIndex
CREATE INDEX "employee_competency_competency_id_idx" ON "employee_competency"("competency_id");

-- CreateIndex
CREATE INDEX "employee_competency_created_by_idx" ON "employee_competency"("created_by");

-- CreateIndex
CREATE INDEX "employee_competency_tenant_id_idx" ON "employee_competency"("tenant_id");

-- CreateIndex
CREATE INDEX "employee_competency_updated_by_idx" ON "employee_competency"("updated_by");

-- CreateIndex
CREATE UNIQUE INDEX "employee_competency_employee_id_competency_id_key" ON "employee_competency"("employee_id", "competency_id");

-- CreateIndex
CREATE INDEX "employee_level_level_id_idx" ON "employee_level"("level_id");

-- CreateIndex
CREATE UNIQUE INDEX "employee_level_employee_id_level_id_key" ON "employee_level"("employee_id", "level_id");

-- CreateIndex
CREATE INDEX "employee_program_program_id_idx" ON "employee_program"("program_id");

-- CreateIndex
CREATE UNIQUE INDEX "employee_program_employee_id_program_id_key" ON "employee_program"("employee_id", "program_id");

-- CreateIndex
CREATE INDEX "employee_topic_scores_topic_id_idx" ON "employee_topic_scores"("topic_id");

-- CreateIndex
CREATE INDEX "employee_topic_scores_employee_id_topic_id_idx" ON "employee_topic_scores"("employee_id", "topic_id");

-- CreateIndex
CREATE UNIQUE INDEX "employee_topic_scores_employee_id_topic_id_key" ON "employee_topic_scores"("employee_id", "topic_id");

-- CreateIndex
CREATE INDEX "employee_program_scores_employee_id_idx" ON "employee_program_scores"("employee_id");

-- CreateIndex
CREATE INDEX "employee_program_scores_score_idx" ON "employee_program_scores"("score");

-- CreateIndex
CREATE UNIQUE INDEX "employee_program_scores_employee_id_program_id_key" ON "employee_program_scores"("employee_id", "program_id");

-- CreateIndex
CREATE UNIQUE INDEX "users_level_code_name_key" ON "users_level"("code_name");

-- CreateIndex
CREATE INDEX "users_level_tenant_id_idx" ON "users_level"("tenant_id");

-- CreateIndex
CREATE INDEX "users_next_level_created_by_idx" ON "users_next_level"("created_by");

-- CreateIndex
CREATE INDEX "users_next_level_next_level_id_idx" ON "users_next_level"("next_level_id");

-- CreateIndex
CREATE INDEX "users_next_level_updated_by_idx" ON "users_next_level"("updated_by");

-- CreateIndex
CREATE UNIQUE INDEX "users_next_level_level_id_next_level_id_key" ON "users_next_level"("level_id", "next_level_id");

-- CreateIndex
CREATE INDEX "level_competency_competency_id_idx" ON "level_competency"("competency_id");

-- CreateIndex
CREATE INDEX "level_competency_level_id_idx" ON "level_competency"("level_id");

-- CreateIndex
CREATE INDEX "articles_article_group_id_idx" ON "articles_article"("group_id");

-- CreateIndex
CREATE INDEX "articles_article_status_idx" ON "articles_article"("status");

-- CreateIndex
CREATE INDEX "articles_article_tenant_id_idx" ON "articles_article"("tenant_id");

-- CreateIndex
CREATE INDEX "articles_article_departments_department_id_idx" ON "articles_article_departments"("department_id");

-- CreateIndex
CREATE UNIQUE INDEX "articles_article_departments_article_id_department_id_key" ON "articles_article_departments"("article_id", "department_id");

-- CreateIndex
CREATE INDEX "articles_group_department_id_idx" ON "articles_group"("department_id");

-- CreateIndex
CREATE INDEX "articles_group_status_idx" ON "articles_group"("status");

-- CreateIndex
CREATE INDEX "articles_group_tenant_id_idx" ON "articles_group"("tenant_id");

-- CreateIndex
CREATE INDEX "articles_personal_employee_id_idx" ON "articles_personal"("employee_id");

-- CreateIndex
CREATE INDEX "articles_personal_status_idx" ON "articles_personal"("status");

-- CreateIndex
CREATE INDEX "articles_personal_tenant_id_idx" ON "articles_personal"("tenant_id");

-- CreateIndex
CREATE INDEX "competency_created_by_idx" ON "competency"("created_by");

-- CreateIndex
CREATE INDEX "competency_tenant_id_idx" ON "competency"("tenant_id");

-- CreateIndex
CREATE INDEX "competency_updated_by_idx" ON "competency"("updated_by");

-- CreateIndex
CREATE UNIQUE INDEX "competency_rank_code_name_key" ON "competency"("rank", "code_name");

-- CreateIndex
CREATE INDEX "programs_created_at_idx" ON "programs"("created_at");

-- CreateIndex
CREATE INDEX "programs_competency_id_idx" ON "programs"("competency_id");

-- CreateIndex
CREATE INDEX "programs_created_by_idx" ON "programs"("created_by");

-- CreateIndex
CREATE INDEX "programs_updated_by_idx" ON "programs"("updated_by");

-- CreateIndex
CREATE INDEX "programs_tenant_id_idx" ON "programs"("tenant_id");

-- CreateIndex
CREATE INDEX "program_materials_program_id_idx" ON "program_materials"("program_id");

-- CreateIndex
CREATE INDEX "program_department_department_id_idx" ON "program_department"("department_id");

-- CreateIndex
CREATE UNIQUE INDEX "program_department_program_id_department_id_key" ON "program_department"("program_id", "department_id");

-- CreateIndex
CREATE INDEX "program_prerequisite_prerequisite_id_idx" ON "program_prerequisite"("prerequisite_id");

-- CreateIndex
CREATE INDEX "program_prerequisite_program_id_idx" ON "program_prerequisite"("program_id");

-- CreateIndex
CREATE INDEX "program_prerequisite_program_id_sequence_idx" ON "program_prerequisite"("program_id", "sequence");

-- CreateIndex
CREATE UNIQUE INDEX "program_prerequisite_program_id_prerequisite_id_key" ON "program_prerequisite"("program_id", "prerequisite_id");

-- CreateIndex
CREATE INDEX "program_level_level_id_idx" ON "program_level"("level_id");

-- CreateIndex
CREATE UNIQUE INDEX "program_level_program_id_level_id_key" ON "program_level"("program_id", "level_id");

-- CreateIndex
CREATE INDEX "program_feedbacks_program_id_idx" ON "program_feedbacks"("program_id");

-- CreateIndex
CREATE INDEX "question_templates_tenant_id_idx" ON "question_templates"("tenant_id");

-- CreateIndex
CREATE INDEX "question_template_answers_question_template_id_idx" ON "question_template_answers"("question_template_id");

-- CreateIndex
CREATE INDEX "question_template_answers_tenant_id_idx" ON "question_template_answers"("tenant_id");

-- CreateIndex
CREATE INDEX "questions_quiz_id_idx" ON "questions"("quiz_id");

-- CreateIndex
CREATE INDEX "questions_created_at_idx" ON "questions"("created_at");

-- CreateIndex
CREATE INDEX "questions_tenant_id_idx" ON "questions"("tenant_id");

-- CreateIndex
CREATE INDEX "quizzes_employee_id_idx" ON "quizzes"("employee_id");

-- CreateIndex
CREATE INDEX "quizzes_source_id_idx" ON "quizzes"("source_id");

-- CreateIndex
CREATE INDEX "quizzes_department_id_idx" ON "quizzes"("department_id");

-- CreateIndex
CREATE INDEX "quizzes_tenant_id_idx" ON "quizzes"("tenant_id");

-- CreateIndex
CREATE INDEX "quizzes_created_at_idx" ON "quizzes"("created_at");

-- CreateIndex
CREATE INDEX "question_answers_created_at_idx" ON "question_answers"("created_at");

-- CreateIndex
CREATE INDEX "question_answers_question_id_idx" ON "question_answers"("question_id");

-- CreateIndex
CREATE INDEX "question_answers_tenant_id_idx" ON "question_answers"("tenant_id");

-- CreateIndex
CREATE INDEX "answers_question_id_idx" ON "answers"("question_id");

-- CreateIndex
CREATE INDEX "topics_tenant_id_idx" ON "topics"("tenant_id");

-- CreateIndex
CREATE INDEX "topics_created_at_idx" ON "topics"("created_at");

-- CreateIndex
CREATE INDEX "question_template_topic_question_template_id_idx" ON "question_template_topic"("question_template_id");

-- CreateIndex
CREATE INDEX "question_template_topic_topic_id_idx" ON "question_template_topic"("topic_id");

-- CreateIndex
CREATE INDEX "file_tenant_id_idx" ON "file"("tenant_id");

-- CreateIndex
CREATE INDEX "file_file_name_idx" ON "file"("file_name");

-- CreateIndex
CREATE INDEX "memos_tenant_id_idx" ON "memos"("tenant_id");

-- CreateIndex
CREATE INDEX "memos_chunk_id_idx" ON "memos"("chunk_id");

-- CreateIndex
CREATE INDEX "chat_sessions_user_id_idx" ON "chat_sessions"("user_id");

-- CreateIndex
CREATE INDEX "chat_sessions_tenant_id_idx" ON "chat_sessions"("tenant_id");

-- CreateIndex
CREATE INDEX "chat_messages_session_id_idx" ON "chat_messages"("session_id");

-- CreateIndex
CREATE UNIQUE INDEX "certificates_code_key" ON "certificates"("code");

-- CreateIndex
CREATE INDEX "certificates_employee_id_idx" ON "certificates"("employee_id");

-- CreateIndex
CREATE INDEX "notifications_employee_id_idx" ON "notifications"("employee_id");

-- CreateIndex
CREATE INDEX "gamification_badges_tenant_id_idx" ON "gamification_badges"("tenant_id");

-- CreateIndex
CREATE UNIQUE INDEX "gamification_employee_badges_employee_id_badge_id_key" ON "gamification_employee_badges"("employee_id", "badge_id");

-- CreateIndex
CREATE INDEX "gamification_logs_employee_id_idx" ON "gamification_logs"("employee_id");

-- CreateIndex
CREATE INDEX "gamification_logs_created_at_idx" ON "gamification_logs"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "_RolePermissions_AB_unique" ON "_RolePermissions"("A", "B");

-- CreateIndex
CREATE INDEX "_RolePermissions_B_index" ON "_RolePermissions"("B");

-- AddForeignKey
ALTER TABLE "department" ADD CONSTRAINT "department_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "branches_departments" ADD CONSTRAINT "branches_departments_branch_id_fkey" FOREIGN KEY ("branch_id") REFERENCES "branches"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "branches_departments" ADD CONSTRAINT "branches_departments_department_id_fkey" FOREIGN KEY ("department_id") REFERENCES "department"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "branches" ADD CONSTRAINT "branches_region_id_fkey" FOREIGN KEY ("region_id") REFERENCES "regions"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "branches" ADD CONSTRAINT "branches_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "regions" ADD CONSTRAINT "regions_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "users_user" ADD CONSTRAINT "users_user_role_id_fkey" FOREIGN KEY ("role_id") REFERENCES "Role"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "auth_login_history" ADD CONSTRAINT "auth_login_history_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users_user"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "social_accounts" ADD CONSTRAINT "social_accounts_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users_user"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "token_blacklist_blacklistedtoken" ADD CONSTRAINT "token_blacklist_blacklistedtoken_token_id_fkey" FOREIGN KEY ("token_id") REFERENCES "token_blacklist_outstandingtoken"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "token_blacklist_outstandingtoken" ADD CONSTRAINT "token_blacklist_outstandingtoken_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users_user"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "tenants_tenantsetting" ADD CONSTRAINT "tenants_tenantsetting_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "users_employee" ADD CONSTRAINT "users_employee_level_id_fkey" FOREIGN KEY ("level_id") REFERENCES "users_level"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "users_employee" ADD CONSTRAINT "users_employee_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "users_employee" ADD CONSTRAINT "users_employee_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users_user"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "users_employee_departments" ADD CONSTRAINT "users_employee_departments_department_id_fkey" FOREIGN KEY ("department_id") REFERENCES "department"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "users_employee_departments" ADD CONSTRAINT "users_employee_departments_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "employee_status_logs" ADD CONSTRAINT "employee_status_logs_created_by_fkey" FOREIGN KEY ("created_by") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "employee_status_logs" ADD CONSTRAINT "employee_status_logs_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "employee_status_logs" ADD CONSTRAINT "employee_status_logs_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "employee_competency" ADD CONSTRAINT "employee_competency_competency_id_fkey" FOREIGN KEY ("competency_id") REFERENCES "competency"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "employee_competency" ADD CONSTRAINT "employee_competency_created_by_fkey" FOREIGN KEY ("created_by") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "employee_competency" ADD CONSTRAINT "employee_competency_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "employee_competency" ADD CONSTRAINT "employee_competency_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "employee_competency" ADD CONSTRAINT "employee_competency_updated_by_fkey" FOREIGN KEY ("updated_by") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "employee_level" ADD CONSTRAINT "employee_level_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "employee_level" ADD CONSTRAINT "employee_level_level_id_fkey" FOREIGN KEY ("level_id") REFERENCES "users_level"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "employee_program" ADD CONSTRAINT "employee_program_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "employee_program" ADD CONSTRAINT "employee_program_program_id_fkey" FOREIGN KEY ("program_id") REFERENCES "programs"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "employee_topic_scores" ADD CONSTRAINT "employee_topic_scores_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "employee_topic_scores" ADD CONSTRAINT "employee_topic_scores_topic_id_fkey" FOREIGN KEY ("topic_id") REFERENCES "topics"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "users_level" ADD CONSTRAINT "users_level_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "users_next_level" ADD CONSTRAINT "users_next_level_created_by_fkey" FOREIGN KEY ("created_by") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "users_next_level" ADD CONSTRAINT "users_next_level_level_id_fkey" FOREIGN KEY ("level_id") REFERENCES "users_level"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "users_next_level" ADD CONSTRAINT "users_next_level_next_level_id_fkey" FOREIGN KEY ("next_level_id") REFERENCES "users_level"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "users_next_level" ADD CONSTRAINT "users_next_level_updated_by_fkey" FOREIGN KEY ("updated_by") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "level_competency" ADD CONSTRAINT "level_competency_competency_id_fkey" FOREIGN KEY ("competency_id") REFERENCES "competency"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "level_competency" ADD CONSTRAINT "level_competency_level_id_fkey" FOREIGN KEY ("level_id") REFERENCES "users_level"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "articles_article" ADD CONSTRAINT "articles_article_group_id_fkey" FOREIGN KEY ("group_id") REFERENCES "articles_group"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "articles_article" ADD CONSTRAINT "articles_article_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "articles_article_departments" ADD CONSTRAINT "articles_article_departments_article_id_fkey" FOREIGN KEY ("article_id") REFERENCES "articles_article"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "articles_article_departments" ADD CONSTRAINT "articles_article_departments_department_id_fkey" FOREIGN KEY ("department_id") REFERENCES "department"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "articles_group" ADD CONSTRAINT "articles_group_department_id_fkey" FOREIGN KEY ("department_id") REFERENCES "department"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "articles_group" ADD CONSTRAINT "articles_group_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "articles_personal" ADD CONSTRAINT "articles_personal_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "articles_personal" ADD CONSTRAINT "articles_personal_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "competency" ADD CONSTRAINT "competency_created_by_fkey" FOREIGN KEY ("created_by") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "competency" ADD CONSTRAINT "competency_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "competency" ADD CONSTRAINT "competency_updated_by_fkey" FOREIGN KEY ("updated_by") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "programs" ADD CONSTRAINT "programs_competency_id_fkey" FOREIGN KEY ("competency_id") REFERENCES "competency"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "programs" ADD CONSTRAINT "programs_created_by_fkey" FOREIGN KEY ("created_by") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "programs" ADD CONSTRAINT "programs_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "programs" ADD CONSTRAINT "programs_updated_by_fkey" FOREIGN KEY ("updated_by") REFERENCES "users_employee"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "program_materials" ADD CONSTRAINT "program_materials_program_id_fkey" FOREIGN KEY ("program_id") REFERENCES "programs"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "program_materials" ADD CONSTRAINT "program_materials_article_id_fkey" FOREIGN KEY ("article_id") REFERENCES "articles_article"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "program_materials" ADD CONSTRAINT "program_materials_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "file"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "program_materials" ADD CONSTRAINT "program_materials_memo_id_fkey" FOREIGN KEY ("memo_id") REFERENCES "memos"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "program_department" ADD CONSTRAINT "program_department_department_id_fkey" FOREIGN KEY ("department_id") REFERENCES "department"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "program_department" ADD CONSTRAINT "program_department_program_id_fkey" FOREIGN KEY ("program_id") REFERENCES "programs"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "program_prerequisite" ADD CONSTRAINT "program_prerequisite_program_id_fkey" FOREIGN KEY ("program_id") REFERENCES "programs"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "program_prerequisite" ADD CONSTRAINT "program_prerequisite_prerequisite_id_fkey" FOREIGN KEY ("prerequisite_id") REFERENCES "programs"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "program_level" ADD CONSTRAINT "program_level_level_id_fkey" FOREIGN KEY ("level_id") REFERENCES "users_level"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "program_level" ADD CONSTRAINT "program_level_program_id_fkey" FOREIGN KEY ("program_id") REFERENCES "programs"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "program_feedbacks" ADD CONSTRAINT "program_feedbacks_program_id_fkey" FOREIGN KEY ("program_id") REFERENCES "programs"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "question_template_answers" ADD CONSTRAINT "question_template_answers_question_template_id_fkey" FOREIGN KEY ("question_template_id") REFERENCES "question_templates"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "questions" ADD CONSTRAINT "questions_question_template_id_fkey" FOREIGN KEY ("question_template_id") REFERENCES "question_templates"("id") ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "questions" ADD CONSTRAINT "questions_quiz_id_fkey" FOREIGN KEY ("quiz_id") REFERENCES "quizzes"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "questions" ADD CONSTRAINT "questions_topic_id_fkey" FOREIGN KEY ("topic_id") REFERENCES "topics"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "question_answers" ADD CONSTRAINT "question_answers_question_id_fkey" FOREIGN KEY ("question_id") REFERENCES "questions"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "answers" ADD CONSTRAINT "answers_question_id_fkey" FOREIGN KEY ("question_id") REFERENCES "questions"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "question_template_topic" ADD CONSTRAINT "question_template_topic_question_template_id_fkey" FOREIGN KEY ("question_template_id") REFERENCES "question_templates"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "question_template_topic" ADD CONSTRAINT "question_template_topic_topic_id_fkey" FOREIGN KEY ("topic_id") REFERENCES "topics"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "file" ADD CONSTRAINT "file_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "file" ADD CONSTRAINT "file_created_by_fkey" FOREIGN KEY ("created_by") REFERENCES "users_employee"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "file" ADD CONSTRAINT "file_updated_by_fkey" FOREIGN KEY ("updated_by") REFERENCES "users_employee"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "memos" ADD CONSTRAINT "memos_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "chat_sessions" ADD CONSTRAINT "chat_sessions_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users_user"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "chat_sessions" ADD CONSTRAINT "chat_sessions_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "chat_messages" ADD CONSTRAINT "chat_messages_session_id_fkey" FOREIGN KEY ("session_id") REFERENCES "chat_sessions"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "chat_messages" ADD CONSTRAINT "chat_messages_file_id_fkey" FOREIGN KEY ("file_id") REFERENCES "file"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "certificates" ADD CONSTRAINT "certificates_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "users_employee"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "certificates" ADD CONSTRAINT "certificates_program_id_fkey" FOREIGN KEY ("program_id") REFERENCES "programs"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notifications" ADD CONSTRAINT "notifications_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "users_employee"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "gamification_badges" ADD CONSTRAINT "gamification_badges_tenant_id_fkey" FOREIGN KEY ("tenant_id") REFERENCES "tenants_tenant"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "gamification_employee_badges" ADD CONSTRAINT "gamification_employee_badges_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "users_employee"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "gamification_employee_badges" ADD CONSTRAINT "gamification_employee_badges_badge_id_fkey" FOREIGN KEY ("badge_id") REFERENCES "gamification_badges"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "gamification_logs" ADD CONSTRAINT "gamification_logs_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "users_employee"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_RolePermissions" ADD CONSTRAINT "_RolePermissions_A_fkey" FOREIGN KEY ("A") REFERENCES "auth_permissions"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_RolePermissions" ADD CONSTRAINT "_RolePermissions_B_fkey" FOREIGN KEY ("B") REFERENCES "Role"("id") ON DELETE CASCADE ON UPDATE CASCADE;
