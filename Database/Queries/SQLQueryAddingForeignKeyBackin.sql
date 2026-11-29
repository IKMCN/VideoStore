ALTER TABLE dbo.rental ADD CONSTRAINT FK_Rental_Employee
FOREIGN KEY (EmployeeId) REFERENCES dbo.Employee(Id);