USE [master];
GO

IF DB_ID(N'QuizManagementSystem') IS NULL
    CREATE DATABASE [QuizManagementSystem];
GO

USE [QuizManagementSystem];
GO

SET XACT_ABORT ON;
BEGIN TRANSACTION;

IF OBJECT_ID(N'dbo.users', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.users (
        id int IDENTITY(1, 1) PRIMARY KEY,
        username varchar(255) NOT NULL,
        password_hash varchar(255) NOT NULL,
        created_at datetime NULL DEFAULT GETDATE(),
        updated_at datetime NULL DEFAULT GETDATE(),
        is_admin bit NULL DEFAULT 0
    );
END;

IF OBJECT_ID(N'dbo.Quiz', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Quiz (
        id int IDENTITY(1, 1) PRIMARY KEY,
        title varchar(255) NOT NULL,
        [description] nvarchar(max) NULL,
        created_at datetime NOT NULL DEFAULT GETDATE(),
        updated_at datetime NOT NULL DEFAULT GETDATE(),
        [time] int NOT NULL DEFAULT 300
    );
END;

IF OBJECT_ID(N'dbo.Questions', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Questions (
        id int IDENTITY(1, 1) PRIMARY KEY,
        quiz_id int NULL,
        question_text nvarchar(max) NULL,
        created_at datetime NOT NULL DEFAULT GETDATE(),
        updated_at datetime NOT NULL DEFAULT GETDATE()
    );
END;

IF OBJECT_ID(N'dbo.Options', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Options (
        option_id int IDENTITY(1, 1) PRIMARY KEY,
        question_id int NULL,
        option_text nvarchar(255) NULL,
        is_correct bit NULL,
        created_at datetime NOT NULL DEFAULT GETDATE(),
        updated_at datetime NOT NULL DEFAULT GETDATE()
    );
END;

IF OBJECT_ID(N'dbo.Result', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Result (
        result_id int IDENTITY(1, 1) PRIMARY KEY,
        quiz_id int NULL,
        user_id int NULL,
        score int NULL,
        created_at datetime NULL DEFAULT GETDATE(),
        updated_at datetime NULL DEFAULT GETDATE()
    );
END;

COMMIT TRANSACTION;
GO
