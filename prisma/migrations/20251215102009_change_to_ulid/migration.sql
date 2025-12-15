/*
  Warnings:

  - The primary key for the `Role` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `Role` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `A` on the `_RolePermissions` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `B` on the `_RolePermissions` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `answers` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `answers` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `question_id` on the `answers` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `answers` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `articles_article` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `articles_article` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `articles_article` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `group_id` on the `articles_article` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `articles_article_departments` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `article_id` on the `articles_article_departments` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `department_id` on the `articles_article_departments` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `articles_group` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `articles_group` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `department_id` on the `articles_group` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `articles_group` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `articles_personal` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `articles_personal` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `employee_id` on the `articles_personal` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `articles_personal` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `auth_login_history` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `user_id` on the `auth_login_history` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `auth_permissions` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `auth_permissions` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `branches` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `branches` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `region_id` on the `branches` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `branches` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `branches_departments` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `branch_id` on the `branches_departments` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `department_id` on the `branches_departments` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `certificates` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `certificates` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `employee_id` on the `certificates` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `program_id` on the `certificates` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `chat_messages` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `chat_messages` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `session_id` on the `chat_messages` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `file_id` on the `chat_messages` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `chat_sessions` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `chat_sessions` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `user_id` on the `chat_sessions` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `chat_sessions` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `competency` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `competency` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `created_by` on the `competency` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `competency` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `updated_by` on the `competency` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `department` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `department` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `department` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `employee_competency` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `competency_id` on the `employee_competency` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `created_by` on the `employee_competency` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `employee_id` on the `employee_competency` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `employee_competency` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `updated_by` on the `employee_competency` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `employee_level` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `employee_id` on the `employee_level` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `level_id` on the `employee_level` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `employee_program` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `employee_id` on the `employee_program` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `program_id` on the `employee_program` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `employee_program_scores` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `employee_program_scores` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `employee_id` on the `employee_program_scores` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `employee_program_scores` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `program_id` on the `employee_program_scores` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `employee_status_logs` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `employee_status_logs` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `created_by` on the `employee_status_logs` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `employee_id` on the `employee_status_logs` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `employee_status_logs` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `employee_topic_scores` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `employee_id` on the `employee_topic_scores` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `topic_id` on the `employee_topic_scores` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `employee_topic_scores` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `feature_flag_featureflag` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `feature_flag_featureflag` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `file` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `file` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `file` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `created_by` on the `file` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `updated_by` on the `file` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `gamification_badges` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `gamification_badges` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `gamification_badges` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `gamification_employee_badges` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `employee_id` on the `gamification_employee_badges` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `badge_id` on the `gamification_employee_badges` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `gamification_logs` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `employee_id` on the `gamification_logs` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `source_id` on the `gamification_logs` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `level_competency` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `competency_id` on the `level_competency` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `level_id` on the `level_competency` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `memos` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `memos` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `memos` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `mobile_version` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `mobile_version` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `notifications` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `notifications` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `employee_id` on the `notifications` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `program_department` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `program_id` on the `program_department` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `department_id` on the `program_department` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `program_feedbacks` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `program_feedbacks` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `program_id` on the `program_feedbacks` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `user_id` on the `program_feedbacks` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `program_level` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `program_id` on the `program_level` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `level_id` on the `program_level` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `program_materials` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `program_materials` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `program_id` on the `program_materials` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `article_id` on the `program_materials` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `file_id` on the `program_materials` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `memo_id` on the `program_materials` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `program_prerequisite` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `program_id` on the `program_prerequisite` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `prerequisite_id` on the `program_prerequisite` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `programs` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `programs` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `competency_id` on the `programs` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `created_by` on the `programs` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `programs` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `updated_by` on the `programs` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `question_answers` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `question_answers` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `question_id` on the `question_answers` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `question_answers` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `question_template_answers` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `question_template_answers` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `question_template_id` on the `question_template_answers` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `question_template_answers` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `question_template_topic` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `question_template_id` on the `question_template_topic` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `topic_id` on the `question_template_topic` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `question_templates` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `question_templates` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `question_templates` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `questions` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `questions` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `questions` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `question_template_id` on the `questions` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `quiz_id` on the `questions` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `topic_id` on the `questions` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `quizzes` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `quizzes` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `employee_id` on the `quizzes` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `quizzes` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `department_id` on the `quizzes` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `source_id` on the `quizzes` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `regions` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `regions` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `regions` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `social_accounts` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `social_accounts` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `user_id` on the `social_accounts` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `tenants_tenant` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `tenants_tenant` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `tenants_tenantsetting` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `tenants_tenantsetting` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `tenants_tenantsetting` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `token_blacklist_outstandingtoken` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `user_id` on the `token_blacklist_outstandingtoken` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `topics` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `topics` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `topics` table. The data in that column could be lost. The data in that column will be cast from `Text` to `Char(26)`.
  - The primary key for the `users_employee` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `users_employee` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `users_employee` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `user_id` on the `users_employee` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `level_id` on the `users_employee` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `users_employee_departments` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `employee_id` on the `users_employee_departments` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `department_id` on the `users_employee_departments` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `users_level` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `users_level` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `tenant_id` on the `users_level` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `users_next_level` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `created_by` on the `users_next_level` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `level_id` on the `users_next_level` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `next_level_id` on the `users_next_level` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `updated_by` on the `users_next_level` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - The primary key for the `users_user` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to alter the column `id` on the `users_user` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.
  - You are about to alter the column `role_id` on the `users_user` table. The data in that column could be lost. The data in that column will be cast from `Char(32)` to `Char(26)`.

*/
-- DropForeignKey
ALTER TABLE "_RolePermissions" DROP CONSTRAINT "_RolePermissions_A_fkey";

-- DropForeignKey
ALTER TABLE "_RolePermissions" DROP CONSTRAINT "_RolePermissions_B_fkey";

-- DropForeignKey
ALTER TABLE "answers" DROP CONSTRAINT "answers_question_id_fkey";

-- DropForeignKey
ALTER TABLE "articles_article" DROP CONSTRAINT "articles_article_group_id_fkey";

-- DropForeignKey
ALTER TABLE "articles_article" DROP CONSTRAINT "articles_article_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "articles_article_departments" DROP CONSTRAINT "articles_article_departments_article_id_fkey";

-- DropForeignKey
ALTER TABLE "articles_article_departments" DROP CONSTRAINT "articles_article_departments_department_id_fkey";

-- DropForeignKey
ALTER TABLE "articles_group" DROP CONSTRAINT "articles_group_department_id_fkey";

-- DropForeignKey
ALTER TABLE "articles_group" DROP CONSTRAINT "articles_group_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "articles_personal" DROP CONSTRAINT "articles_personal_employee_id_fkey";

-- DropForeignKey
ALTER TABLE "articles_personal" DROP CONSTRAINT "articles_personal_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "auth_login_history" DROP CONSTRAINT "auth_login_history_user_id_fkey";

-- DropForeignKey
ALTER TABLE "branches" DROP CONSTRAINT "branches_region_id_fkey";

-- DropForeignKey
ALTER TABLE "branches" DROP CONSTRAINT "branches_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "branches_departments" DROP CONSTRAINT "branches_departments_branch_id_fkey";

-- DropForeignKey
ALTER TABLE "branches_departments" DROP CONSTRAINT "branches_departments_department_id_fkey";

-- DropForeignKey
ALTER TABLE "certificates" DROP CONSTRAINT "certificates_employee_id_fkey";

-- DropForeignKey
ALTER TABLE "certificates" DROP CONSTRAINT "certificates_program_id_fkey";

-- DropForeignKey
ALTER TABLE "chat_messages" DROP CONSTRAINT "chat_messages_file_id_fkey";

-- DropForeignKey
ALTER TABLE "chat_messages" DROP CONSTRAINT "chat_messages_session_id_fkey";

-- DropForeignKey
ALTER TABLE "chat_sessions" DROP CONSTRAINT "chat_sessions_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "chat_sessions" DROP CONSTRAINT "chat_sessions_user_id_fkey";

-- DropForeignKey
ALTER TABLE "competency" DROP CONSTRAINT "competency_created_by_fkey";

-- DropForeignKey
ALTER TABLE "competency" DROP CONSTRAINT "competency_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "competency" DROP CONSTRAINT "competency_updated_by_fkey";

-- DropForeignKey
ALTER TABLE "department" DROP CONSTRAINT "department_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "employee_competency" DROP CONSTRAINT "employee_competency_competency_id_fkey";

-- DropForeignKey
ALTER TABLE "employee_competency" DROP CONSTRAINT "employee_competency_created_by_fkey";

-- DropForeignKey
ALTER TABLE "employee_competency" DROP CONSTRAINT "employee_competency_employee_id_fkey";

-- DropForeignKey
ALTER TABLE "employee_competency" DROP CONSTRAINT "employee_competency_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "employee_competency" DROP CONSTRAINT "employee_competency_updated_by_fkey";

-- DropForeignKey
ALTER TABLE "employee_level" DROP CONSTRAINT "employee_level_employee_id_fkey";

-- DropForeignKey
ALTER TABLE "employee_level" DROP CONSTRAINT "employee_level_level_id_fkey";

-- DropForeignKey
ALTER TABLE "employee_program" DROP CONSTRAINT "employee_program_employee_id_fkey";

-- DropForeignKey
ALTER TABLE "employee_program" DROP CONSTRAINT "employee_program_program_id_fkey";

-- DropForeignKey
ALTER TABLE "employee_status_logs" DROP CONSTRAINT "employee_status_logs_created_by_fkey";

-- DropForeignKey
ALTER TABLE "employee_status_logs" DROP CONSTRAINT "employee_status_logs_employee_id_fkey";

-- DropForeignKey
ALTER TABLE "employee_status_logs" DROP CONSTRAINT "employee_status_logs_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "employee_topic_scores" DROP CONSTRAINT "employee_topic_scores_employee_id_fkey";

-- DropForeignKey
ALTER TABLE "employee_topic_scores" DROP CONSTRAINT "employee_topic_scores_topic_id_fkey";

-- DropForeignKey
ALTER TABLE "file" DROP CONSTRAINT "file_created_by_fkey";

-- DropForeignKey
ALTER TABLE "file" DROP CONSTRAINT "file_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "file" DROP CONSTRAINT "file_updated_by_fkey";

-- DropForeignKey
ALTER TABLE "gamification_badges" DROP CONSTRAINT "gamification_badges_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "gamification_employee_badges" DROP CONSTRAINT "gamification_employee_badges_badge_id_fkey";

-- DropForeignKey
ALTER TABLE "gamification_employee_badges" DROP CONSTRAINT "gamification_employee_badges_employee_id_fkey";

-- DropForeignKey
ALTER TABLE "gamification_logs" DROP CONSTRAINT "gamification_logs_employee_id_fkey";

-- DropForeignKey
ALTER TABLE "level_competency" DROP CONSTRAINT "level_competency_competency_id_fkey";

-- DropForeignKey
ALTER TABLE "level_competency" DROP CONSTRAINT "level_competency_level_id_fkey";

-- DropForeignKey
ALTER TABLE "memos" DROP CONSTRAINT "memos_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "notifications" DROP CONSTRAINT "notifications_employee_id_fkey";

-- DropForeignKey
ALTER TABLE "program_department" DROP CONSTRAINT "program_department_department_id_fkey";

-- DropForeignKey
ALTER TABLE "program_department" DROP CONSTRAINT "program_department_program_id_fkey";

-- DropForeignKey
ALTER TABLE "program_feedbacks" DROP CONSTRAINT "program_feedbacks_program_id_fkey";

-- DropForeignKey
ALTER TABLE "program_level" DROP CONSTRAINT "program_level_level_id_fkey";

-- DropForeignKey
ALTER TABLE "program_level" DROP CONSTRAINT "program_level_program_id_fkey";

-- DropForeignKey
ALTER TABLE "program_materials" DROP CONSTRAINT "program_materials_article_id_fkey";

-- DropForeignKey
ALTER TABLE "program_materials" DROP CONSTRAINT "program_materials_file_id_fkey";

-- DropForeignKey
ALTER TABLE "program_materials" DROP CONSTRAINT "program_materials_memo_id_fkey";

-- DropForeignKey
ALTER TABLE "program_materials" DROP CONSTRAINT "program_materials_program_id_fkey";

-- DropForeignKey
ALTER TABLE "program_prerequisite" DROP CONSTRAINT "program_prerequisite_prerequisite_id_fkey";

-- DropForeignKey
ALTER TABLE "program_prerequisite" DROP CONSTRAINT "program_prerequisite_program_id_fkey";

-- DropForeignKey
ALTER TABLE "programs" DROP CONSTRAINT "programs_competency_id_fkey";

-- DropForeignKey
ALTER TABLE "programs" DROP CONSTRAINT "programs_created_by_fkey";

-- DropForeignKey
ALTER TABLE "programs" DROP CONSTRAINT "programs_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "programs" DROP CONSTRAINT "programs_updated_by_fkey";

-- DropForeignKey
ALTER TABLE "question_answers" DROP CONSTRAINT "question_answers_question_id_fkey";

-- DropForeignKey
ALTER TABLE "question_template_answers" DROP CONSTRAINT "question_template_answers_question_template_id_fkey";

-- DropForeignKey
ALTER TABLE "question_template_topic" DROP CONSTRAINT "question_template_topic_question_template_id_fkey";

-- DropForeignKey
ALTER TABLE "question_template_topic" DROP CONSTRAINT "question_template_topic_topic_id_fkey";

-- DropForeignKey
ALTER TABLE "questions" DROP CONSTRAINT "questions_question_template_id_fkey";

-- DropForeignKey
ALTER TABLE "questions" DROP CONSTRAINT "questions_quiz_id_fkey";

-- DropForeignKey
ALTER TABLE "questions" DROP CONSTRAINT "questions_topic_id_fkey";

-- DropForeignKey
ALTER TABLE "regions" DROP CONSTRAINT "regions_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "social_accounts" DROP CONSTRAINT "social_accounts_user_id_fkey";

-- DropForeignKey
ALTER TABLE "tenants_tenantsetting" DROP CONSTRAINT "tenants_tenantsetting_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "token_blacklist_blacklistedtoken" DROP CONSTRAINT "token_blacklist_blacklistedtoken_token_id_fkey";

-- DropForeignKey
ALTER TABLE "token_blacklist_outstandingtoken" DROP CONSTRAINT "token_blacklist_outstandingtoken_user_id_fkey";

-- DropForeignKey
ALTER TABLE "users_employee" DROP CONSTRAINT "users_employee_level_id_fkey";

-- DropForeignKey
ALTER TABLE "users_employee" DROP CONSTRAINT "users_employee_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "users_employee" DROP CONSTRAINT "users_employee_user_id_fkey";

-- DropForeignKey
ALTER TABLE "users_employee_departments" DROP CONSTRAINT "users_employee_departments_department_id_fkey";

-- DropForeignKey
ALTER TABLE "users_employee_departments" DROP CONSTRAINT "users_employee_departments_employee_id_fkey";

-- DropForeignKey
ALTER TABLE "users_level" DROP CONSTRAINT "users_level_tenant_id_fkey";

-- DropForeignKey
ALTER TABLE "users_next_level" DROP CONSTRAINT "users_next_level_created_by_fkey";

-- DropForeignKey
ALTER TABLE "users_next_level" DROP CONSTRAINT "users_next_level_level_id_fkey";

-- DropForeignKey
ALTER TABLE "users_next_level" DROP CONSTRAINT "users_next_level_next_level_id_fkey";

-- DropForeignKey
ALTER TABLE "users_next_level" DROP CONSTRAINT "users_next_level_updated_by_fkey";

-- DropForeignKey
ALTER TABLE "users_user" DROP CONSTRAINT "users_user_role_id_fkey";

-- AlterTable
ALTER TABLE "Role" DROP CONSTRAINT "Role_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "Role_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "_RolePermissions" ALTER COLUMN "A" SET DATA TYPE CHAR(26),
ALTER COLUMN "B" SET DATA TYPE CHAR(26);

-- AlterTable
ALTER TABLE "answers" DROP CONSTRAINT "answers_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "question_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "answers_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "articles_article" DROP CONSTRAINT "articles_article_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "group_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "articles_article_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "articles_article_departments" DROP CONSTRAINT "articles_article_departments_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "article_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "department_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "articles_article_departments_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "articles_article_departments_id_seq";

-- AlterTable
ALTER TABLE "articles_group" DROP CONSTRAINT "articles_group_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "department_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "articles_group_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "articles_personal" DROP CONSTRAINT "articles_personal_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "employee_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "articles_personal_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "auth_login_history" DROP CONSTRAINT "auth_login_history_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "user_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "auth_login_history_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "auth_login_history_id_seq";

-- AlterTable
ALTER TABLE "auth_permissions" DROP CONSTRAINT "auth_permissions_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "auth_permissions_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "branches" DROP CONSTRAINT "branches_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "region_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "branches_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "branches_departments" DROP CONSTRAINT "branches_departments_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "branch_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "department_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "branches_departments_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "branches_departments_id_seq";

-- AlterTable
ALTER TABLE "certificates" DROP CONSTRAINT "certificates_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "employee_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "program_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "certificates_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "chat_messages" DROP CONSTRAINT "chat_messages_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "session_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "file_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "chat_messages_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "chat_sessions" DROP CONSTRAINT "chat_sessions_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "user_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "chat_sessions_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "competency" DROP CONSTRAINT "competency_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "created_by" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "updated_by" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "competency_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "department" DROP CONSTRAINT "department_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "department_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "employee_competency" DROP CONSTRAINT "employee_competency_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "competency_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "created_by" SET DATA TYPE CHAR(26),
ALTER COLUMN "employee_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "updated_by" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "employee_competency_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "employee_competency_id_seq";

-- AlterTable
ALTER TABLE "employee_level" DROP CONSTRAINT "employee_level_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "employee_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "level_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "employee_level_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "employee_level_id_seq";

-- AlterTable
ALTER TABLE "employee_program" DROP CONSTRAINT "employee_program_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "employee_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "program_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "employee_program_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "employee_program_id_seq";

-- AlterTable
ALTER TABLE "employee_program_scores" DROP CONSTRAINT "employee_program_scores_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "employee_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "program_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "employee_program_scores_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "employee_status_logs" DROP CONSTRAINT "employee_status_logs_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "created_by" SET DATA TYPE CHAR(26),
ALTER COLUMN "employee_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "employee_status_logs_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "employee_topic_scores" DROP CONSTRAINT "employee_topic_scores_pkey",
ALTER COLUMN "employee_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "topic_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "employee_topic_scores_pkey" PRIMARY KEY ("employee_id", "topic_id");

-- AlterTable
ALTER TABLE "feature_flag_featureflag" DROP CONSTRAINT "feature_flag_featureflag_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "feature_flag_featureflag_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "file" DROP CONSTRAINT "file_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "created_by" SET DATA TYPE CHAR(26),
ALTER COLUMN "updated_by" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "file_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "gamification_badges" DROP CONSTRAINT "gamification_badges_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "gamification_badges_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "gamification_employee_badges" DROP CONSTRAINT "gamification_employee_badges_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "employee_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "badge_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "gamification_employee_badges_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "gamification_employee_badges_id_seq";

-- AlterTable
ALTER TABLE "gamification_logs" DROP CONSTRAINT "gamification_logs_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "employee_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "source_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "gamification_logs_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "gamification_logs_id_seq";

-- AlterTable
ALTER TABLE "level_competency" DROP CONSTRAINT "level_competency_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "competency_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "level_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "level_competency_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "level_competency_id_seq";

-- AlterTable
ALTER TABLE "memos" DROP CONSTRAINT "memos_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "memos_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "mobile_version" DROP CONSTRAINT "mobile_version_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "mobile_version_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "notifications" DROP CONSTRAINT "notifications_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "employee_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "notifications_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "program_department" DROP CONSTRAINT "program_department_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "program_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "department_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "program_department_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "program_department_id_seq";

-- AlterTable
ALTER TABLE "program_feedbacks" DROP CONSTRAINT "program_feedbacks_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "program_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "user_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "program_feedbacks_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "program_level" DROP CONSTRAINT "program_level_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "program_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "level_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "program_level_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "program_level_id_seq";

-- AlterTable
ALTER TABLE "program_materials" DROP CONSTRAINT "program_materials_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "program_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "article_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "file_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "memo_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "program_materials_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "program_prerequisite" DROP CONSTRAINT "program_prerequisite_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "program_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "prerequisite_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "program_prerequisite_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "program_prerequisite_id_seq";

-- AlterTable
ALTER TABLE "programs" DROP CONSTRAINT "programs_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "competency_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "created_by" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "updated_by" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "programs_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "question_answers" DROP CONSTRAINT "question_answers_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "question_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "question_answers_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "question_template_answers" DROP CONSTRAINT "question_template_answers_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "question_template_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "question_template_answers_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "question_template_topic" DROP CONSTRAINT "question_template_topic_pkey",
ALTER COLUMN "question_template_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "topic_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "question_template_topic_pkey" PRIMARY KEY ("question_template_id", "topic_id");

-- AlterTable
ALTER TABLE "question_templates" DROP CONSTRAINT "question_templates_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "question_templates_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "questions" DROP CONSTRAINT "questions_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "question_template_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "quiz_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "topic_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "questions_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "quizzes" DROP CONSTRAINT "quizzes_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "employee_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "department_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "source_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "quizzes_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "regions" DROP CONSTRAINT "regions_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "regions_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "social_accounts" DROP CONSTRAINT "social_accounts_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "user_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "social_accounts_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "tenants_tenant" DROP CONSTRAINT "tenants_tenant_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "tenants_tenant_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "tenants_tenantsetting" DROP CONSTRAINT "tenants_tenantsetting_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "tenants_tenantsetting_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "token_blacklist_blacklistedtoken" ALTER COLUMN "token_id" SET DATA TYPE CHAR(26);

-- AlterTable
ALTER TABLE "token_blacklist_outstandingtoken" DROP CONSTRAINT "token_blacklist_outstandingtoken_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "user_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "token_blacklist_outstandingtoken_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "token_blacklist_outstandingtoken_id_seq";

-- AlterTable
ALTER TABLE "topics" DROP CONSTRAINT "topics_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "topics_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "users_employee" DROP CONSTRAINT "users_employee_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "user_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "level_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "users_employee_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "users_employee_departments" DROP CONSTRAINT "users_employee_departments_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "employee_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "department_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "users_employee_departments_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "users_employee_departments_id_seq";

-- AlterTable
ALTER TABLE "users_level" DROP CONSTRAINT "users_level_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "tenant_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "users_level_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "users_next_level" DROP CONSTRAINT "users_next_level_pkey",
ALTER COLUMN "id" DROP DEFAULT,
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "created_by" SET DATA TYPE CHAR(26),
ALTER COLUMN "level_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "next_level_id" SET DATA TYPE CHAR(26),
ALTER COLUMN "updated_by" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "users_next_level_pkey" PRIMARY KEY ("id");
DROP SEQUENCE "users_next_level_id_seq";

-- AlterTable
ALTER TABLE "users_user" DROP CONSTRAINT "users_user_pkey",
ALTER COLUMN "id" SET DATA TYPE CHAR(26),
ALTER COLUMN "role_id" SET DATA TYPE CHAR(26),
ADD CONSTRAINT "users_user_pkey" PRIMARY KEY ("id");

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
