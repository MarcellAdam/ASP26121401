-- Kockavár társasjáték-kölcsönző (BoardGameLibrary)
-- SQL Server (LocalDB) szkript. Az adatok kitaláltak.
-- Bármikor újra lefuttatható: előbb törli a meglévő adatbázist.

USE master;
GO

IF DB_ID(N'BoardGameLibrary') IS NOT NULL
BEGIN
    ALTER DATABASE BoardGameLibrary SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE BoardGameLibrary;
END
GO

CREATE DATABASE BoardGameLibrary;
GO

USE BoardGameLibrary;
GO

CREATE TABLE BoardGames (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(80) NOT NULL,
    Publisher NVARCHAR(50) NOT NULL,
    MinPlayers INT NOT NULL,
    MaxPlayers INT NOT NULL,
    PlayingTime INT NOT NULL,      -- egy játszma hossza percben
    MinAge INT NOT NULL,           -- ennyi évestől ajánlott
    IsAvailable BIT NOT NULL       -- 1: bent van, kölcsönözhető; 0: ki van kölcsönözve
);
GO

INSERT INTO BoardGames (Title, Publisher, MinPlayers, MaxPlayers, PlayingTime, MinAge, IsAvailable) VALUES
(N'Kincsvadászok a Mátrában', N'Kockavár Kiadó', 2, 5, 45, 8, 1),
(N'Vasútépítők', N'Gőzös Játékműhely', 2, 4, 60, 10, 1),
(N'Holdfény-kert', N'Pipacs Games', 1, 4, 40, 10, 0),
(N'Szavak harca', N'Kockavár Kiadó', 3, 8, 20, 10, 1),
(N'Lápvidék titka', N'Ködös Domb Kiadó', 1, 1, 50, 12, 1),
(N'Piactér', N'Gőzös Játékműhely', 2, 2, 30, 8, 1),
(N'Ősök öröksége', N'Ködös Domb Kiadó', 2, 4, 120, 14, 1),
(N'Kalandor kártyák', N'Pipacs Games', 2, 6, 30, 8, 1),
(N'Mézeskalács-verseny', N'Kockavár Kiadó', 2, 4, 25, 6, 1),
(N'Dunai hajósok', N'Gőzös Játékműhely', 3, 5, 90, 12, 0),
(N'Bagolyposta', N'Pipacs Games', 2, 4, 15, 6, 1),
(N'Csillagtérkép', N'Ködös Domb Kiadó', 1, 4, 60, 12, 1),
(N'Hétpróba', N'Kockavár Kiadó', 4, 10, 45, 12, 1),
(N'Ügyes kezek', N'Pipacs Games', 2, 6, 20, 7, 0),
(N'Toronyőrök', N'Ködös Domb Kiadó', 2, 4, 75, 12, 1),
(N'Rejtvényvár', N'Kockavár Kiadó', 1, 6, 30, 8, 1),
(N'Szüreti mulatság', N'Gőzös Játékműhely', 2, 5, 40, 8, 1),
(N'Árnyékvadász', N'Pipacs Games', 2, 2, 20, 10, 1),
(N'Vándorcirkusz', N'Gőzös Játékműhely', 2, 6, 50, 9, 1),
(N'Kaptárépítők', N'Ködös Domb Kiadó', 1, 5, 60, 10, 1),
(N'Gyöngyhalászok', N'Pipacs Games', 3, 6, 35, 8, 1),
(N'Nagy társasjáték-maraton', N'Kockavár Kiadó', 3, 12, 180, 14, 1),
(N'Lámpásünnep', N'Pipacs Games', 2, 4, 30, 8, 1),
(N'Bányászok', N'Gőzös Játékműhely', 2, 5, 45, 10, 0);
GO

SELECT COUNT(*) AS GameCount FROM BoardGames;
GO
