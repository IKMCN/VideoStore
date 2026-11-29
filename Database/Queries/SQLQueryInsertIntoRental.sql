USE Videostore;
INSERT INTO dbo.Rental 
(CustomerId, InventoryId, EmployeeId, RentalStartDate, RentalDueDate, PricePaid)
VALUES
(1, 1, 1, '2026-11-24', '2026-11-27', 1.50),
(2, 3, 2, '2026-11-24', '2026-11-27', 2.51),
(3, 4, 3, '2026-11-24', '2026-11-27', 3.89);