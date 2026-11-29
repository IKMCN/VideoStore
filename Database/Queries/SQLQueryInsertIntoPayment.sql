USE Videostore;
INSERT INTO dbo.Payment 
(CustomerId, RentalId, AmountPaid, PaymentDate, PaymentMethod)
VALUES
(3, 3, 1.50, '2026-11-27', 'Cash'),
(2, 4, 2.50, '2026-11-28', 'Card'),
(1, 5, 3.53, '2026-11-30', 'Cash');