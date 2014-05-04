/*
 * Manufacturing Production Warehouse
 * Project #44 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSIS
 * Created: 2013
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'ManufacturingDW')
BEGIN
    ALTER DATABASE ManufacturingDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ManufacturingDW;
END
GO

CREATE DATABASE ManufacturingDW
ON PRIMARY
(
    NAME = 'ManufacturingDW_Data',
    FILENAME = 'C:\SQLData\ManufacturingDW_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'ManufacturingDW_Log',
    FILENAME = 'C:\SQLData\ManufacturingDW_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE ManufacturingDW SET RECOVERY SIMPLE;
ALTER DATABASE ManufacturingDW SET AUTO_UPDATE_STATISTICS ON;
GO

USE ManufacturingDW;
GO

PRINT 'Database ManufacturingDW created successfully';
PRINT 'Project: Manufacturing Production Warehouse';
PRINT 'Description: Output, downtime, and defects analysis';
GO
