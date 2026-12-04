CREATE PROCEDURE dbo.spFilm_GetAll
AS
BEGIN
    SET NOCOUNT ON;

    SELECT Id, Title, Genre, Rating, ReleaseYear, RunningTimeMins, RentalPrice
    FROM dbo.Film;
END
