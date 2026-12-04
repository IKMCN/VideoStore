CREATE TABLE dbo.Inventory
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Barcode NVARCHAR(20) NOT NULL UNIQUE,
    FilmId INT NOT NULL,
    RentalStatus NVARCHAR(20) NOT NULL,
    CONSTRAINT FK_Inventory_Film FOREIGN KEY (FilmId) REFERENCES dbo.Film(Id),
    CONSTRAINT CK_Inventory_RentalStatus CHECK (RentalStatus IN ('Available', 'Rented', 'Lost', 'Damaged'))
);
