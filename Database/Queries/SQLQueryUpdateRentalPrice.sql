Insert into Inventory (
Barcode, FilmId, RentalStatus)
VALUES 
(012345678, 3, 'Lost'),
(012345678, 3, 'Lost');

Select * from Inventory;

Delete from Dbo.Inventory 
WHERE Id =8;