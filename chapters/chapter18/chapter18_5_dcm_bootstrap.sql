-- Chapter 18: OPTIONAL bootstrap for the DCM version of the sandbox plan
-- (section "Releasing and maintaining the workspace").
-- Run once as ACCOUNTADMIN, after the setup script, before the first DCM plan.
-- Prerequisites: sandbox account; CONTROL_DB from the setup script; Snowflake CLI
-- with DCM support for the plan and deploy commands in the README.
-- Validation: official Snowflake docs checked November 2026; not yet run live.
-- Placeholders: none.
-- Roles: ACCOUNTADMIN creates PLATFORM_DEPLOYER, the owner of the DCM project,
-- following the deployment-role pattern of Chapter 10. SYSADMIN inherits it, so
-- the platform keeps the same recovery path as in the hand-built lab.
-- PLATFORM_DEPLOYER needs CREATE ROLE, CREATE WAREHOUSE and CREATE DATABASE on the
-- account because the platform project defines all three.

USE ROLE ACCOUNTADMIN;
CREATE ROLE PLATFORM_DEPLOYER;
GRANT CREATE DATABASE, CREATE WAREHOUSE, CREATE ROLE
    ON ACCOUNT TO ROLE PLATFORM_DEPLOYER;
GRANT ROLE PLATFORM_DEPLOYER TO ROLE SYSADMIN;
USE ROLE SYSADMIN;
CREATE SCHEMA CONTROL_DB.DCM;
GRANT USAGE ON DATABASE CONTROL_DB TO ROLE PLATFORM_DEPLOYER;
GRANT USAGE, CREATE DCM PROJECT ON SCHEMA CONTROL_DB.DCM
    TO ROLE PLATFORM_DEPLOYER;
GRANT USAGE ON WAREHOUSE ADMIN_WH TO ROLE PLATFORM_DEPLOYER;
SHOW GRANTS TO ROLE PLATFORM_DEPLOYER;
-- EXPECT: SHOW GRANTS lists CREATE DATABASE, CREATE WAREHOUSE and CREATE ROLE on the
-- account, USAGE on CONTROL_DB and ADMIN_WH, and USAGE and CREATE DCM PROJECT on
-- CONTROL_DB.DCM.
