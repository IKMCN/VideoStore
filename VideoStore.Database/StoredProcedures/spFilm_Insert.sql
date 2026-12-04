CREATE PROCEDURE dbo.spFilm_Insert
    @Title NVARCHAR(200),
    @Genre NVARCHAR(50),
    @Rating NVARCHAR(10),
    @ReleaseYear INT,
    @RunningTimeMins INT,
    @RentalPrice DECIMAL(5,2)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Film (Title, Genre, Rating, ReleaseYear, RunningTimeMins, RentalPrice)
    VALUES (@Title, @Genre, @Rating, @ReleaseYear, @RunningTimeMins, @RentalPrice);

    -- Return the new row, including the Id the database created
    SELECT Id, Title, Genre, Rating, ReleaseYear, RunningTimeMins, RentalPrice
    FROM dbo.Film
    WHERE Id = SCOPE_IDENTITY();
END
