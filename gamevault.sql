-- GameVault PostgreSQL Database Project

-- DEVELOPERS
CREATE TABLE developers (
    id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    country VARCHAR(50),
    founded_year INT
);

-- GAMES
CREATE TABLE games (
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    price NUMERIC(10,2),
    release_date DATE,
    rating NUMERIC(3,1),
    developer_id INT,
    CONSTRAINT fk_developer
        FOREIGN KEY (developer_id)
        REFERENCES developers(id)
        ON DELETE CASCADE
);

-- GENRES
CREATE TABLE genres (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    description TEXT
);

-- GAMES_GENRES (Many to Many)
CREATE TABLE games_genres (
    id SERIAL PRIMARY KEY,
    game_id INT,
    genre_id INT,
    CONSTRAINT fk_game
        FOREIGN KEY (game_id)
        REFERENCES games(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_genre
        FOREIGN KEY (genre_id)
        REFERENCES genres(id)
        ON DELETE CASCADE
);

INSERT INTO developers (company_name, country, founded_year) VALUES
('CD Projekt Red', 'Poland', 2002),
('Rockstar Games', 'USA', 1998),
('Bethesda', 'USA', 1986),
('Ubisoft', 'France', 1986),
('Valve', 'USA', 1996);

INSERT INTO genres (name, description) VALUES
('RPG', 'Role Playing Game'),
('Open World', 'Open map gameplay'),
('Horror', 'Scary themed games'),
('FPS', 'First Person Shooter'),
('Sports', 'Sport simulation games');

INSERT INTO games (title, price, release_date, rating, developer_id) VALUES
('The Witcher 3', 799.99, '2015-05-19', 9.5, 1),
('Cyberpunk 2077', 699.99, '2020-12-10', 8.0, 1),
('GTA V', 899.99, '2013-09-17', 9.7, 2),
('Red Dead Redemption 2', 999.99, '2018-10-26', 9.8, 2),
('Skyrim', 499.99, '2011-11-11', 9.2, 3),
('DOOM Eternal', 599.99, '2020-03-20', 8.8, 3),
('Assassins Creed Valhalla', 749.99, '2020-11-10', 8.4, 4),
('Far Cry 6', 699.99, '2021-10-07', 7.9, 4),
('Half-Life 2', 299.99, '2004-11-16', 9.6, 5),
('Counter-Strike 2', 0.00, '2023-09-27', 8.5, 5);


INSERT INTO games_genres (game_id, genre_id) VALUES
(1,1),(1,2),
(2,1),(2,2),
(3,2),
(4,2),
(5,1),
(6,4),
(7,2),
(8,4),
(9,4),
(10,4);

-- Tüm oyunlara %10 indirim
UPDATE games
SET price = price * 0.9;

-- Cyberpunk puan düzeltme
UPDATE games
SET rating = 9.0
WHERE title = 'Cyberpunk 2077';

-- Far Cry 6 silme
DELETE FROM games
WHERE title = 'Far Cry 6';

-- Tüm oyunlar + geliştirici
SELECT g.title, g.price, d.company_name
FROM games g
JOIN developers d ON g.developer_id = d.id;

-- RPG oyunlar
SELECT g.title, g.rating
FROM games g
JOIN games_genres gg ON g.id = gg.game_id
JOIN genres gr ON gg.genre_id = gr.id
WHERE gr.name = 'RPG';

-- 500 TL üzeri pahalı oyunlar
SELECT title, price
FROM games
WHERE price > 500
ORDER BY price DESC;

-- İçinde "War" geçenler
SELECT title
FROM games
WHERE title ILIKE '%war%';











