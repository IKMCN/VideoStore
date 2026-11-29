CREATE TABLE Rental (
Id INT IDENTITY (1,1) PRIMARY KEY,
CustomerId INT NOT NULL,
InventoryId INT NOT NULL,
RentalStartDate DATE NOT NULL,
RentalDueDate DATE NOT NULL,
RentalReturnDate DATE NOT NULL,
PricePaid DECIMAL(5,2) NOT NULL,
EmployeeId INT NOT NULL
CONSTRAINT FK_Rental_Customer FOREIGN KEY (CustomerId) REFERENCES dbo.Customer(Id),
CONSTRAINT FK_Rental_Inventory FOREIGN KEY (InventoryId) REFERENCES dbo.Inventory(Id),
CONSTRAINT FK_Rental_Employee FOREIGN KEY (EmployeeId) REFERENCES dbo.Employee(Id)
);