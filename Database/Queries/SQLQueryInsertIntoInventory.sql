USE Videostore;
INSERT INTO dbo.Inventory 
(Barcode, FilmId,RentalStatus)
VALUES
(123456789, 2, 'Rented'),
(987654321, 2, 'Available'),
(123456788, 3, 'Available'),
(123456799, 3, 'Rented');