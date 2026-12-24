/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    This script creates a new database named 'datawarehouse' after checking if it already exists.
    If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas
    within the database: 'bronze', 'silver', and 'gold'.

WARNING:
    Running this script will drop the entire 'datawarehouse' database if it exists.
    All data in the database will be permanently deleted. Proceed with caution
    and ensure you have proper backups before running this script.

HOW TO RUN:
    Execute via psql (do not run as a single transaction block in GUI tools):
    psql -U postgres -f scripts/init_database.sql
*/

-- Connect to the default database before dropping the target database
\c postgres

-- Drop and recreate the 'datawarehouse' database (PostgreSQL 13+)
DROP DATABASE IF EXISTS datawarehouse WITH (FORCE);
CREATE DATABASE datawarehouse;

-- Switch connection to the newly created database
\c datawarehouse

-- Create Schemas
CREATE SCHEMA bronze;
CREATE SCHEMA silver;
CREATE SCHEMA gold;
