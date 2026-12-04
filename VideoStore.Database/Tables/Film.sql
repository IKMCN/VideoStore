CREATE TABLE dbo.Film
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(200) NOT NULL,
    Genre NVARCHAR(50) NOT NULL,
    Rating NVARCHAR(10) NOT NULL,
    ReleaseYear INT NOT NULL,
    RunningTimeMins INT NOT NULL,
    RentalPrice DECIMAL(5,2) NOT NULL
);
