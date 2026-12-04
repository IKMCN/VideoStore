CREATE PROCEDURE dbo.spFilm_Delete
    @Id INT
AS
BEGIN
    SET NOCOUNT ON;

    -- Can't delete a film that still has copies in inventory
    IF EXISTS (SELECT 1 FROM dbo.Inventory WHERE FilmId = @Id)
    BEGIN
        SELECT -1 AS Result;
        RETURN;
    END

    DELETE FROM dbo.Film
    WHERE Id = @Id;

    SELECT @@ROWCOUNT AS Result;   -- 1 = deleted, 0 = no film with that Id
END
