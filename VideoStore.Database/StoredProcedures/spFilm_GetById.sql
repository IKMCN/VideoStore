CREATE PROCEDURE dbo.spFilm_GetById
    @Id INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT Id, Title, Genre, Rating, ReleaseYear, RunningTimeMins, RentalPrice
    FROM dbo.Film
    WHERE Id = @Id;
END
