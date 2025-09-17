
CREATE PROCEDURE [dbo].[GetMovies]
AS
BEGIN
    SELECT * FROM Movies;
END;
GO
CREATE PROCEDURE [dbo].[GetMovieById]
    @Id int
AS
BEGIN
    SELECT * FROM Movies WHERE IdMovie = @Id;
END;
GO

CREATE PROCEDURE [dbo].[UpdateMovie]
    @Id int,
    @Title varchar(64),
    @Director varchar(64),
    @Anio int,
    @Genre varchar(64)
AS
BEGIN
    UPDATE Movies
    SET Title = @Title, Director = @Director, Anio = @Anio, Genre = @Genre
    WHERE IdMovie = @Id;
END;
Go
CREATE PROCEDURE [dbo].[DeleteMovie]
    @Id int
AS
BEGIN
    DELETE FROM Movies WHERE IdMovie = @Id;
END;

