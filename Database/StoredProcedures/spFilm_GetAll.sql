USE [Videostore]
GO

/****** Object:  StoredProcedure [dbo].[spFilm_GetAll]    Script Date: 29/11/2026 14:15:39 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[spFilm_GetAll]
AS
BEGIN
SET NOCOUNT ON;
SELECT ID, Title, Genre, Rating, ReleaseYear, RunningTimeMins, RentalPrice FROM dbo.Film;
END
GO

