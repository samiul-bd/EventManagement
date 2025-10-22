------DDL

USE master
GO

IF DB_ID ('EventManagement') IS NOT NULL
DROP DATABASE EventManagement
GO

CREATE DATABASE EventManagement on (
NAME = EventManagement_data,
FILENAME = 'H:\IsDB\Projects\EventManagement\EventManagement_data.mdf',
SIZE =25 MB,
MAXSIZE = 100 MB,
FILEGROWTH= 5%
)

LOG ON(
NAME = EventManagement_log,
FILENAME = 'H:\IsDB\Projects\EventManagement\EventManagement_data.ldf',
SIZE =2 MB,
MAXSIZE = 10 MB,
FILEGROWTH= 1%
)
GO

