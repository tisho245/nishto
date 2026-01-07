CREATE TABLE genres (
    genre_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    description TEXT
);

CREATE TABLE directors (
    director_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    nationality VARCHAR(50)
);

CREATE TABLE actors (
    actor_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    nationality VARCHAR(50)
);

CREATE TABLE movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    director_id INT,
    release_date DATE,
    duration INT,
    rating DECIMAL(3,1),
    budget DECIMAL(15,2),
    box_office DECIMAL(15,2),
    genre_id INT,
    FOREIGN KEY (director_id) REFERENCES directors(director_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

CREATE TABLE movie_actors (
    movie_id INT,
    actor_id INT,
    role VARCHAR(100),
    PRIMARY KEY (movie_id, actor_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (actor_id) REFERENCES actors(actor_id)
);

INSERT INTO genres (name, description) VALUES
('Action', 'High-energy films with chase scenes and stunts'),
('Drama', 'Character-driven stories with emotional themes'),
('Comedy', 'Light-hearted films meant to make audiences laugh'),
('Sci-Fi', 'Science fiction exploring futuristic concepts'),
('Horror', 'Films designed to frighten and thrill');

INSERT INTO directors (first_name, last_name, birth_date, nationality) VALUES
('Christopher', 'Nolan', '1970-07-30', 'British'),
('Martin', 'Scorsese', '1942-11-17', 'American'),
('Quentin', 'Tarantino', '1963-03-27', 'American'),
('Steven', 'Spielberg', '1946-12-18', 'American'),
('James', 'Cameron', '1954-08-16', 'Canadian');

INSERT INTO actors (first_name, last_name, birth_date, nationality) VALUES
('Leonardo', 'DiCaprio', '1974-11-11', 'American'),
('Brad', 'Pitt', '1963-12-18', 'American'),
('Tom', 'Cruise', '1962-07-03', 'American'),
('Meryl', 'Streep', '1949-06-22', 'American'),
('Morgan', 'Freeman', '1937-06-01', 'American'),
('Robert', 'De Niro', '1943-08-17', 'American'),
('Al', 'Pacino', '1940-04-25', 'American'),
('Samuel L.', 'Jackson', '1948-12-21', 'American'),
('Christian', 'Bale', '1974-01-30', 'British'),
('Tom', 'Hanks', '1956-07-09', 'American');

INSERT INTO movies (title, director_id, release_date, duration, rating, budget, box_office, genre_id) VALUES
('Inception', 1, '2010-07-16', 148, 8.8, 160000000, 836836967, 4),
('The Dark Knight', 1, '2008-07-18', 152, 9.0, 185000000, 1004558444, 1),
('Goodfellas', 2, '1990-09-19', 146, 8.7, 25000000, 47100000, 2),
('Pulp Fiction', 3, '1994-10-14', 154, 8.9, 8000000, 213928762, 2),
('Jurassic Park', 4, '1993-06-11', 127, 8.1, 63000000, 914691118, 4),
('Titanic', 5, '1997-12-19', 195, 7.8, 200000000, 2201647264, 2),
('The Departed', 2, '2006-10-06', 151, 8.5, 90000000, 291465373, 2),
('Kill Bill: Vol. 1', 3, '2003-10-10', 111, 8.1, 30000000, 180949045, 1),
('E.T.', 4, '1982-06-11', 115, 7.8, 10500000, 792910554, 4),
('Avatar', 5, '2009-12-18', 162, 7.8, 237000000, 2847246203, 4),
('Interstellar', 1, '2014-11-07', 169, 8.6, 165000000, 701729206, 4),
('The Wolf of Wall Street', 2, '2013-12-25', 180, 8.2, 100000000, 392000694, 2),
('Django Unchained', 3, '2012-12-25', 165, 8.4, 100000000, 425368238, 1),
('Saving Private Ryan', 4, '1998-07-24', 169, 8.6, 70000000, 482349603, 2),
('The Terminator', 5, '1984-10-26', 107, 8.0, 6400000, 78371200, 1),
('Dunkirk', 1, '2017-07-21', 106, 7.8, 100000000, 526940665, 2),
('The Irishman', 2, '2019-11-27', 209, 7.8, 159000000, 8000000, 2),
('Once Upon a Time in Hollywood', 3, '2019-07-26', 161, 7.6, 90000000, 374565754, 2),
('Ready Player One', 4, '2018-03-29', 140, 7.4, 175000000, 582890172, 4),
('Aliens', 5, '1986-07-18', 137, 8.3, 18500000, 131060248, 4);

INSERT INTO movie_actors (movie_id, actor_id, role) VALUES
(1, 1, 'Cobb'),
(2, 9, 'Bruce Wayne/Batman'),
(3, 6, 'James Conway'),
(4, 8, 'Jules Winnfield'),
(5, 8, 'Ray Arnold'),
(6, 1, 'Jack Dawson'),
(7, 1, 'Billy Costigan'),
(8, 8, 'Rufus'),
(9, 1, 'Extra'),
(10, 8, 'Miles Quaritch'),
(11, 9, 'Cooper'),
(12, 1, 'Jordan Belfort'),
(13, 1, 'Calvin Candie'),
(14, 10, 'Captain Miller'),
(15, 1, 'Extra'),
(16, 10, 'Commander'),
(17, 6, 'Frank Sheeran'),
(18, 2, 'Cliff Booth'),
(19, 10, 'James Halliday'),
(20, 8, 'Private Hudson');