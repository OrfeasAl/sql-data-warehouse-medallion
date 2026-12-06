/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    This script creates a new database named 'dwh_Project' after checking if it already exists.
    If the database exists, it is dropped and recreated. Additionally, the script sets up three
    schemas within the database: 'bronze', 'silver', and 'gold'.

WARNING:
    Running this script will drop the entire 'dwh_Project' database if it exists.
    All data in the database will be permanently deleted. Proceed with caution
    and ensure you have proper backups before running this script.
*/

USE master;
GO

-- Drop and recreate the 'dwh_Project' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'dwh_Project')
BEGIN
    ALTER DATABASE dwh_Project SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE dwh_Project;
END;
GO

-- Create the 'dwh_Project' database
CREATE DATABASE dwh_Project;
GO

USE dwh_Project;
GO

-- Create Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
