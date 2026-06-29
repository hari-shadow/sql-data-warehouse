======================================================

-- Create new database using the following query 

create database DataWarehouse;

======================================================

-- Connect to the created Database "DataWarehouse" and 
-- create Schemas using following query

create schema if not exists bronze;

create schema if not exists silver;

create schema if not exists gold;

======================================================

-- call the Stored Procedures to replicate the Medallion Architecture

call bronze.load_bronze();

call silver.load_silver();

call gold.load_gold();


======================================================
