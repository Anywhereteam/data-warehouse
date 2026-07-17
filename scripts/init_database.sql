/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    This script creates a new database named 'DataWarehouse' after checking if it already exists. 
    If the database exists, it is dropped and recreated. Additionally, the script sets up three 
    separate databases to act as layers: 'bronze', 'silver', and 'gold'.

    NOTE: MySQL does not support schemas as namespaces within a single database (unlike SQL Server).
    In MySQL, SCHEMA is just a synonym for DATABASE. So this equivalent creates bronze, silver, and 
    gold as independent databases instead of schemas inside DataWarehouse.

WARNING:
    Running this script will drop the 'DataWarehouse', 'bronze', 'silver', and 'gold' databases if 
    they exist. All data will be permanently deleted. Proceed with caution and ensure you have 
    proper backups before running this script.
*/

-- Drop and recreate the 'DataWarehouse' database
DROP DATABASE IF EXISTS DataWarehouse;
CREATE DATABASE DataWarehouse;

USE DataWarehouse;

-- Create "schemas" (as separate databases, since MySQL has no schema namespaces)
DROP DATABASE IF EXISTS bronze;
CREATE DATABASE bronze;

DROP DATABASE IF EXISTS silver;
CREATE DATABASE silver;

DROP DATABASE IF EXISTS gold;
CREATE DATABASE gold;
