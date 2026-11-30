USE [Videostore]
GO

/****** Object:  StoredProcedure [dbo].[spFilm_Insert]    Script Date: 29/11/2026 14:16:03 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[spFilm_Insert]
@Title NVARCHAR(200),
@Genre NVARCHAR(50),
@Rating NVARCHAR(10),
@ReleaseYear INT,
@RunningTimeMins INT,
@RentalPrice DECIMAL(5,2)
AS
BEGIN
SET NOCOUNT ON;
INSERT INTO dbo.Film(Title , Genre, Rating,ReleaseYear, RunningTimeMins, RentalPrice)
VALUES (@Title , @Genre, @Rating, @ReleaseYear, @RunningTimeMins, @RentalPrice);
END
GO

