CREATE PROCEDURE dbo.spFilm_Update
    @Id INT,
    @Title NVARCHAR(200),
    @Genre NVARCHAR(50),
    @Rating NVARCHAR(10),
    @ReleaseYear INT,
    @RunningTimeMins INT,
    @RentalPrice DECIMAL(5,2)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Film
    SET Title = @Title,
        Genre = @Genre,
        Rating = @Rating,
        ReleaseYear = @ReleaseYear,
        RunningTimeMins = @RunningTimeMins,
        RentalPrice = @RentalPrice
    WHERE Id = @Id;

    -- Returns the updated row, or nothing if no film has that Id
    SELECT Id, Title, Genre, Rating, ReleaseYear, RunningTimeMins, RentalPrice
    FROM dbo.Film
    WHERE Id = @Id;
END
