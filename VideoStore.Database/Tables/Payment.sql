CREATE TABLE dbo.Payment
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    CustomerId INT NOT NULL,
    RentalId INT NULL,
    PaymentDate DATE NOT NULL,
    AmountPaid DECIMAL(5,2) NOT NULL,
    PaymentMethod NVARCHAR(10) NOT NULL,
    CONSTRAINT FK_Payment_Customer FOREIGN KEY (CustomerId) REFERENCES dbo.Customer(Id),
    CONSTRAINT FK_Payment_Rental FOREIGN KEY (RentalId) REFERENCES dbo.Rental(Id)
);
