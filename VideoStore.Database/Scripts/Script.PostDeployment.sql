/*
Post-deployment script: runs after every publish.
Every section checks first, so publishing again never duplicates data.
Rows are linked by title, barcode and member number, never by hard-coded Id.
*/

-- Films ------------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Film)
BEGIN
    INSERT INTO dbo.Film (Title, Genre, Rating, ReleaseYear, RunningTimeMins, RentalPrice)
    VALUES
    ('Jaws',               'Thriller', '12', 1975, 124, 2.50),
    ('Aliens',             'Sci-Fi',   '15', 1986, 137, 2.99),
    ('The Goonies',        'Family',   'PG', 1985, 114, 1.99),
    ('Back to the Future', 'Sci-Fi',   'PG', 1985, 116, 2.50),
    ('Ghostbusters',       'Comedy',   'PG', 1984, 105, 1.99);   -- no copies: can be deleted
END

-- Employees --------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Employee)
BEGIN
    INSERT INTO dbo.Employee (FirstName, LastName, Role, Email)
    VALUES
    ('Sam',  'Carter', 'Manager', 'sam.carter@videostore.test'),
    ('Alex', 'Morgan', 'Worker',  'alex.morgan@videostore.test');
END

-- Customers --------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Customer)
BEGIN
    INSERT INTO dbo.Customer (MemberNumber, FirstName, LastName, Email, Balance)
    VALUES
    (1001, 'Jo',    'Bloggs', 'jo.bloggs@example.test',   0.00),
    (1002, 'Chris', 'Smith',  'chris.smith@example.test', 0.00),
    (1003, 'Pat',   'Jones',  'pat.jones@example.test',   3.50);
END

-- Inventory: physical copies ----------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Inventory)
BEGIN
    INSERT INTO dbo.Inventory (Barcode, FilmId, RentalStatus)
    SELECT v.Barcode, f.Id, v.RentalStatus
    FROM (VALUES
        ('0100000001', 'Jaws',               'Available'),
        ('0100000002', 'Jaws',               'Rented'),
        ('0100000003', 'Aliens',             'Available'),
        ('0100000004', 'The Goonies',        'Available'),
        ('0100000005', 'Back to the Future', 'Damaged')
    ) AS v (Barcode, Title, RentalStatus)
    JOIN dbo.Film f ON f.Title = v.Title;
END

-- Rentals: one still out (no return date), one returned -------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Rental)
BEGIN
    INSERT INTO dbo.Rental (CustomerId, InventoryId, EmployeeId, RentalStartDate, RentalDueDate, RentalReturnDate, PricePaid)
    SELECT c.Id, i.Id, e.Id, v.StartDate, v.DueDate, v.ReturnDate, v.Price
    FROM (VALUES
        (1001, '0100000002', 'sam.carter@videostore.test',  CAST(GETDATE() - 1 AS DATE),  CAST(GETDATE() + 2 AS DATE), CAST(NULL AS DATE),          2.50),
        (1002, '0100000003', 'alex.morgan@videostore.test', CAST(GETDATE() - 10 AS DATE), CAST(GETDATE() - 7 AS DATE), CAST(GETDATE() - 8 AS DATE), 2.99)
    ) AS v (MemberNumber, Barcode, EmployeeEmail, StartDate, DueDate, ReturnDate, Price)
    JOIN dbo.Customer  c ON c.MemberNumber = v.MemberNumber
    JOIN dbo.Inventory i ON i.Barcode      = v.Barcode
    JOIN dbo.Employee  e ON e.Email        = v.EmployeeEmail;
END

-- Payments ---------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Payment)
BEGIN
    INSERT INTO dbo.Payment (CustomerId, RentalId, PaymentDate, AmountPaid, PaymentMethod)
    SELECT r.CustomerId, r.Id, r.RentalStartDate, r.PricePaid, 'Card'
    FROM dbo.Rental r;
END
