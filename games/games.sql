CREATE TABLE developers (
    developer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    founded_year INT,
    country VARCHAR(50)
);

CREATE TABLE publishers (
    publisher_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    founded_year INT,
    country VARCHAR(50)
);

CREATE TABLE genres (
    genre_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    description TEXT
);

CREATE TABLE platforms (
    platform_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    manufacturer VARCHAR(50),
    release_date DATE
);

CREATE TABLE games (
    game_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    developer_id INT,
    publisher_id INT,
    release_date DATE,
    genre_id INT,
    metacritic_score INT,
    price DECIMAL(10,2),
    sales_millions DECIMAL(10,2),
    FOREIGN KEY (developer_id) REFERENCES developers(developer_id),
    FOREIGN KEY (publisher_id) REFERENCES publishers(publisher_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

CREATE TABLE game_platforms (
    game_id INT,
    platform_id INT,
    release_date DATE,
    PRIMARY KEY (game_id, platform_id),
    FOREIGN KEY (game_id) REFERENCES games(game_id),
    FOREIGN KEY (platform_id) REFERENCES platforms(platform_id)
);

INSERT INTO developers (name, founded_year, country) VALUES
('Rockstar Games', 1998, 'United States'),
('CD Projekt Red', 1994, 'Poland'),
('Nintendo EPD', 1889, 'Japan'),
('Naughty Dog', 1984, 'United States'),
('FromSoftware', 1986, 'Japan'),
('Bethesda Game Studios', 1986, 'United States'),
('Valve Corporation', 1996, 'United States'),
('Square Enix', 1975, 'Japan');

INSERT INTO publishers (name, founded_year, country) VALUES
('Take-Two Interactive', 1993, 'United States'),
('CD Projekt', 1994, 'Poland'),
('Nintendo', 1889, 'Japan'),
('Sony Interactive', 1993, 'Japan'),
('Bandai Namco', 2006, 'Japan'),
('Bethesda Softworks', 1986, 'United States'),
('Valve Corporation', 1996, 'United States'),
('Square Enix', 1975, 'Japan');

INSERT INTO genres (name, description) VALUES
('Action RPG', 'Role-playing games focused on real-time combat'),
('Open World', 'Games featuring large explorable environments'),
('Platform', 'Games involving jumping between platforms'),
('Action Adventure', 'Games combining action and adventure elements'),
('FPS', 'First-person shooter games'),
('MMORPG', 'Massively multiplayer online role-playing games'),
('Racing', 'Vehicle racing games'),
('Strategy', 'Games focusing on tactical gameplay');

INSERT INTO platforms (name, manufacturer, release_date) VALUES
('PlayStation 5', 'Sony', '2020-11-12'),
('Xbox Series X', 'Microsoft', '2020-11-10'),
('Nintendo Switch', 'Nintendo', '2017-03-03'),
('PC', 'Various', '1981-08-12'),
('PlayStation 4', 'Sony', '2013-11-15'),
('Xbox One', 'Microsoft', '2013-11-22');

INSERT INTO games (title, developer_id, publisher_id, release_date, genre_id, metacritic_score, price, sales_millions) VALUES
('Red Dead Redemption 2', 1, 1, '2018-10-26', 2, 97, 59.99, 50.00),
('The Witcher 3', 2, 2, '2015-05-19', 1, 93, 39.99, 40.00),
('The Legend of Zelda: BOTW', 3, 3, '2017-03-03', 2, 97, 59.99, 29.00),
('The Last of Us Part II', 4, 4, '2020-06-19', 4, 93, 59.99, 10.00),
('Elden Ring', 5, 5, '2022-02-25', 1, 96, 59.99, 20.00),
('Skyrim', 6, 6, '2011-11-11', 1, 94, 39.99, 30.00),
('Half-Life: Alyx', 7, 7, '2020-03-23', 5, 93, 59.99, 2.00),
('Final Fantasy VII Remake', 8, 8, '2020-04-10', 1, 87, 59.99, 5.00),
('GTA V', 1, 1, '2013-09-17', 2, 97, 29.99, 170.00),
('Cyberpunk 2077', 2, 2, '2020-12-10', 1, 86, 59.99, 18.00),
('Super Mario Odyssey', 3, 3, '2017-10-27', 3, 97, 59.99, 24.00),
('Uncharted 4', 4, 4, '2016-05-10', 4, 93, 19.99, 15.00),
('Dark Souls III', 5, 5, '2016-03-24', 1, 89, 59.99, 10.00),
('Fallout 4', 6, 6, '2015-11-10', 1, 88, 29.99, 13.50),
('Portal 2', 7, 7, '2011-04-19', 5, 95, 9.99, 20.00),
('Final Fantasy XIV', 8, 8, '2010-09-30', 6, 83, 59.99, 10.00),
('Bully', 1, 1, '2006-10-17', 4, 87, 14.99, 1.50),
('The Witcher 2', 2, 2, '2011-05-17', 1, 88, 19.99, 1.70),
('Mario Kart 8 Deluxe', 3, 3, '2017-04-28', 7, 92, 59.99, 48.00),
('Crash Bandicoot 4', 4, 4, '2020-10-02', 3, 85, 59.99, 1.00);

INSERT INTO game_platforms (game_id, platform_id, release_date) VALUES
(1, 4, '2018-10-26'),
(1, 5, '2018-10-26'),
(2, 4, '2015-05-19'),
(2, 5, '2015-05-19'),
(3, 3, '2017-03-03'),
(4, 5, '2020-06-19'),
(5, 1, '2022-02-25'),
(5, 2, '2022-02-25'),
(5, 4, '2022-02-25'),
(6, 4, '2011-11-11'),
(7, 4, '2020-03-23'),
(8, 5, '2020-04-10'),
(9, 4, '2013-09-17'),
(9, 5, '2013-09-17'),
(10, 4, '2020-12-10'),
(10, 5, '2020-12-10'),
(11, 3, '2017-10-27'),
(12, 5, '2016-05-10'),
(13, 4, '2016-03-24'),
(13, 5, '2016-03-24'),
(14, 4, '2015-11-10'),
(14, 5, '2015-11-10'),
(15, 4, '2011-04-19'),
(16, 4, '2010-09-30'),
(17, 4, '2006-10-17'),
(18, 4, '2011-05-17'),
(19, 3, '2017-04-28'),
(20, 1, '2020-10-02'),
(20, 2, '2020-10-02');