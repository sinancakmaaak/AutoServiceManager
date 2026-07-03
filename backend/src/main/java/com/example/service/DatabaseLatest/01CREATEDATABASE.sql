-- 1. Yeni veritabanı oluştur
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = N'VehicleMaintenance')
  DROP DATABASE [VehicleMaintenance];
GO

CREATE DATABASE [VehicleMaintenance];
GO

USE [VehicleMaintenance];
GO

-- Uygulama şeması
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'app')
  EXEC('CREATE SCHEMA app AUTHORIZATION dbo;');
GO
