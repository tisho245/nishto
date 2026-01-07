CREATE TABLE genres (
    genre_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    description TEXT
);

CREATE TABLE record_labels (
    label_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    founded_year INT,
    country VARCHAR(50)
);

CREATE TABLE artists (
    artist_id INT PRIMARY KEY AUTO_INCREMENT,
    stage_name VARCHAR(100) NOT NULL,
    real_name VARCHAR(100),
    birth_date DATE,
    nationality VARCHAR(50)
);

CREATE TABLE songs (
    song_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    artist_id INT,
    label_id INT,
    genre_id INT,
    release_date DATE,
    duration TIME,
    views_millions DECIMAL(10,2),
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id),
    FOREIGN KEY (label_id) REFERENCES record_labels(label_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

INSERT INTO genres (name, description) VALUES
('Pop', 'Popular contemporary music'),
('Rock', 'Rock music'),
('Hip Hop', 'Hip hop and rap music'),
('R&B', 'Rhythm and blues'),
('Electronic', 'Electronic dance music'),
('Latin', 'Latin music'),
('K-pop', 'Korean pop music'),
('Alternative', 'Alternative rock and indie music');

INSERT INTO record_labels (name, founded_year, country) VALUES
('Universal Music Group', 1934, 'USA'),
('Sony Music', 1929, 'USA'),
('Warner Music Group', 1958, 'USA'),
('Republic Records', 1995, 'USA'),
('Interscope Records', 1990, 'USA'),
('Columbia Records', 1889, 'USA'),
('YG Entertainment', 1996, 'South Korea'),
('HYBE Labels', 2005, 'South Korea');

INSERT INTO artists (stage_name, real_name, birth_date, nationality) VALUES
('Ed Sheeran', 'Edward Christopher Sheeran', '1991-02-17', 'British'),
('Taylor Swift', 'Taylor Alison Swift', '1989-12-13', 'American'),
('Drake', 'Aubrey Drake Graham', '1986-10-24', 'Canadian'),
('The Weeknd', 'Abel Makkonen Tesfaye', '1990-02-16', 'Canadian'),
('BTS', NULL, '2013-06-13', 'South Korean'),
('Adele', 'Adele Laurie Blue Adkins', '1988-05-05', 'British'),
('Bad Bunny', 'Benito Antonio Martínez Ocasio', '1994-03-10', 'Puerto Rican'),
('Dua Lipa', 'Dua Lipa', '1995-08-22', 'British'),
('Billie Eilish', 'Billie Eilish Pirate Baird O''Connell', '2001-12-18', 'American'),
('Harry Styles', 'Harry Edward Styles', '1994-02-01', 'British');

INSERT INTO songs (title, artist_id, label_id, genre_id, release_date, duration, views_millions) VALUES
('Shape of You', 1, 1, 1, '2017-01-06', '03:53', 5600.00),
('Blinding Lights', 4, 5, 1, '2019-11-29', '03:20', 3200.00),
('Anti-Hero', 2, 4, 1, '2022-10-21', '03:21', 450.00),
('God''s Plan', 3, 4, 3, '2018-01-19', '03:18', 1800.00),
('Dynamite', 5, 8, 7, '2020-08-21', '03:19', 1500.00),
('Easy On Me', 6, 2, 1, '2021-10-15', '03:44', 580.00),
('Butter', 5, 8, 7, '2021-05-21', '02:44', 850.00),
('Don''t Start Now', 8, 3, 1, '2019-11-01', '03:03', 720.00),
('bad guy', 9, 5, 8, '2019-03-29', '03:14', 2300.00),
('As It Was', 10, 2, 1, '2022-03-31', '02:47', 1200.00),
('Perfect', 1, 1, 1, '2017-09-26', '04:23', 2800.00),
('Shake It Off', 2, 4, 1, '2014-08-18', '03:39', 3100.00),
('Hotline Bling', 3, 4, 3, '2015-07-31', '04:27', 1700.00),
('Starboy', 4, 5, 1, '2016-09-21', '03:50', 2200.00),
('Boy With Luv', 5, 8, 7, '2019-04-12', '03:49', 1400.00),
('Rolling in the Deep', 6, 2, 1, '2010-11-29', '03:48', 2000.00),
('Dakiti', 7, 3, 6, '2020-10-30', '03:25', 900.00),
('Levitating', 8, 3, 1, '2020-10-01', '03:23', 650.00),
('everything i wanted', 9, 5, 8, '2019-11-13', '04:05', 480.00),
('Watermelon Sugar', 10, 2, 1, '2020-05-15', '02:54', 1100.00),
('Thinking Out Loud', 1, 1, 1, '2014-09-24', '04:41', 1900.00),
('Blank Space', 2, 4, 1, '2014-11-10', '03:51', 2900.00),
('In My Feelings', 3, 4, 3, '2018-07-10', '03:37', 1300.00),
('Save Your Tears', 4, 5, 1, '2020-08-28', '03:35', 1600.00),
('Permission to Dance', 5, 8, 7, '2021-07-09', '03:07', 500.00),
('Hello', 6, 2, 1, '2015-10-23', '04:55', 2900.00),
('Yonaguni', 7, 3, 6, '2021-06-04', '03:28', 700.00),
('Physical', 8, 3, 1, '2020-01-31', '03:13', 550.00),
('Ocean Eyes', 9, 5, 8, '2016-11-18', '03:20', 1100.00),
('Sign of the Times', 10, 2, 1, '2017-04-07', '05:40', 1000.00);