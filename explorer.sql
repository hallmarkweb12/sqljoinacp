DROP TABLE IF EXISTS Player;
DROP TABLE IF EXISTS Clubs;

CREATE TABLE IF NOT EXISTS Clubs (
    club_id INTEGER PRIMARY KEY,
    club_name TEXT NOT NULL
);

INSERT INTO Clubs VALUES
(1, 'Inter Miami'),
(2, 'Barcelona'),
(5, 'Al Nassr'),
(6, 'Manchester United'),
(7, 'Real Madrid'),
(9, 'Manchester City'),
(100, 'Al Hilal');

CREATE TABLE IF NOT EXISTS Player (
    player_id INTEGER PRIMARY KEY,
    player_name TEXT NOT NULL,
    club_id INTEGER,
    FOREIGN KEY (club_id) REFERENCES Clubs(club_id)
);

INSERT INTO Player VALUES
(1, 'Lionel Messi', 1),
(2, 'Lamine Yamal', 2),
(3, 'Pedri', 2),
(4, 'Raphinha', 2),
(5, 'Cristiano Ronaldo', 5),
(6, 'Bruno Fernandes', 6),
(7, 'Kylian Mbappe', 7),
(8, 'Alejandro Balde', 2),
(9, 'Robert Lewandowski', 2),
(10, 'Jules Kounde', 2),
(11, 'Erling Haaland', 9),
(12, 'Vinicius JR', 7),
(13, 'Neymar JR', 100);


-- INNER JOIN
SELECT
    Player.player_name,
    Clubs.club_name
FROM Player
INNER JOIN Clubs
ON Player.club_id = Clubs.club_id;


-- LEFT JOIN
SELECT
    Player.player_name,
    Clubs.club_name
FROM Player
LEFT JOIN Clubs
ON Player.club_id = Clubs.club_id;

SELECT
    Player.player_name,
    Clubs.club_name
FROM Player
FULL OUTER JOIN Clubs
ON Player.club_id = Clubs.club_id;