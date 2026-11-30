-- Chapter 18: DCM definitions for the platform half of the Payments sandbox plan
-- (section "Releasing and maintaining the workspace").
-- The same objects as the central lines of sample_plan.sql, written as DEFINE and
-- GRANT statements so a scheduled plan reports drift.
-- Validation: official Snowflake docs checked November 2026; not yet run live.
-- Placeholders: none.
-- Roles: PLATFORM_DEPLOYER owns the project and the roles it defines. It must hold
-- SS_PAYMENTS_SANDBOX_ADMIN, because a project-created role that receives OWNERSHIP
-- of an object takes direct ownership away from the project owner.
-- Not in this project: the resource monitor (DCM does not manage monitors, so it
-- stays an ACCOUNTADMIN step), user and group assignment, and everything inside the
-- database. The schemas and grants the team makes belong in a second project owned
-- by SS_PAYMENTS_SANDBOX_ADMIN. The PUBLIC schema that CREATE DATABASE adds stays
-- with the project owner, and no team role receives a grant on it.
-- GRANT OWNERSHIP in DCM has no COPY CURRENT GRANTS option; a new database has no
-- grants to copy, so the handoff below needs none.

DEFINE ROLE SS_PAYMENTS_SANDBOX_ADMIN;
DEFINE ROLE SS_PAYMENTS_SANDBOX_BUILDER;
DEFINE ROLE SS_PAYMENTS_SANDBOX_READER;
GRANT ROLE SS_PAYMENTS_SANDBOX_BUILDER TO ROLE SS_PAYMENTS_SANDBOX_ADMIN;
GRANT ROLE SS_PAYMENTS_SANDBOX_READER TO ROLE SS_PAYMENTS_SANDBOX_ADMIN;
GRANT ROLE SS_PAYMENTS_SANDBOX_ADMIN TO ROLE PLATFORM_DEPLOYER;
DEFINE WAREHOUSE SS_PAYMENTS_SANDBOX_WH
  WAREHOUSE_SIZE = XSMALL
  AUTO_SUSPEND = 60
  AUTO_RESUME = TRUE
  INITIALLY_SUSPENDED = TRUE
  STATEMENT_TIMEOUT_IN_SECONDS = 300
  COMMENT = 'cost_center=CC_PAYMENTS';
GRANT USAGE ON WAREHOUSE SS_PAYMENTS_SANDBOX_WH
  TO ROLE SS_PAYMENTS_SANDBOX_BUILDER;
GRANT USAGE ON WAREHOUSE SS_PAYMENTS_SANDBOX_WH
  TO ROLE SS_PAYMENTS_SANDBOX_READER;
DEFINE DATABASE SS_PAYMENTS_SANDBOX;
GRANT OWNERSHIP ON DATABASE SS_PAYMENTS_SANDBOX
  TO ROLE SS_PAYMENTS_SANDBOX_ADMIN;
