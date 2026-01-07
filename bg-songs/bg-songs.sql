CREATE TABLE genres (
    genre_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    description TEXT
);

CREATE TABLE record_labels (
    label_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    founded_year INT,
    owner VARCHAR(100)
);

CREATE TABLE artists (
    artist_id INT PRIMARY KEY AUTO_INCREMENT,
    stage_name VARCHAR(100) NOT NULL,
    real_name VARCHAR(100),
    birth_date DATE,
    nationality VARCHAR(50)
);

CREATE TABLE composers (
    composer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    nationality VARCHAR(50)
);

CREATE TABLE songs (
    song_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    artist_id INT,
    composer_id INT,
    label_id INT,
    genre_id INT,
    release_date DATE,
    duration TIME,
    views_millions DECIMAL(10,2),
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id),
    FOREIGN KEY (composer_id) REFERENCES composers(composer_id),
    FOREIGN KEY (label_id) REFERENCES record_labels(label_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

INSERT INTO genres (name, description) VALUES
('Поп-фолк', 'Български поп-фолк'),
('Поп', 'Популярна музика'),
('Рок', 'Рок музика'),
('Рап', 'Хип-хоп и рап музика'),
('Джаз', 'Джаз музика');

INSERT INTO record_labels (name, founded_year, owner) VALUES
('Пайнер', 1990, 'Митко Димитров'),
('Ара Мюзик', 1997, 'Росен Стоев'),
('Вирджиния Рекърдс', 1995, 'Станислав Захариев'),
('Monte Music', 1992, 'Монти Петровски'),
('Мега Музика', 1998, 'Иван Иванов');

INSERT INTO artists (stage_name, real_name, birth_date, nationality) VALUES
('Азис', 'Васил Боянов', '1978-03-07', 'Bulgarian'),
('Галена', 'Галина Иванова', '1985-05-21', 'Bulgarian'),
('Преслава', 'Петя Колева', '1984-06-26', 'Bulgarian'),
('Лили Иванова', 'Лиляна Иванова', '1939-04-24', 'Bulgarian'),
('Васил Найденов', 'Васил Найденов', '1950-08-03', 'Bulgarian'),
('Б.Т.Р.', NULL, '1991-01-01', 'Bulgarian'),
('Слави Трифонов', 'Слави Трифонов', '1966-10-18', 'Bulgarian'),
('Графа', 'Владимир Ампов', '1978-12-20', 'Bulgarian'),
('Миро', 'Мирослав Костадинов', '1976-03-10', 'Bulgarian'),
('Любо Киров', 'Любомир Киров', '1973-07-10', 'Bulgarian');

INSERT INTO composers (first_name, last_name, birth_date, nationality) VALUES
('Николай', 'Пращинков', '1970-01-15', 'Bulgarian'),
('Мартин', 'Биолчев', '1975-06-22', 'Bulgarian'),
('Велислав', 'Драганински', '1968-03-30', 'Bulgarian'),
('Тончо', 'Русев', '1932-04-20', 'Bulgarian'),
('Зорница', 'Попова', '1965-09-15', 'Bulgarian');

INSERT INTO songs (title, artist_id, composer_id, label_id, genre_id, release_date, duration, views_millions) VALUES
('Сен Тропе', 1, 1, 1, 1, '2018-06-15', '03:45', 25.5),
('Хавана Тропикана', 2, 2, 1, 1, '2019-07-20', '03:30', 18.2),
('Пиян', 3, 3, 1, 1, '2017-12-01', '04:15', 15.8),
('Ветрове', 4, 4, 3, 2, '1980-05-10', '03:55', 2.4),
('Междузвездни нощи', 5, 4, 3, 2, '1985-08-30', '03:40', 1.7),
('Няма не искам', 6, 3, 3, 3, '2005-11-15', '04:05', 4.3),
('Вечерай, Радо', 7, 2, 4, 2, '2000-02-28', '03:50', 8.9),
('Крадена любов', 8, 5, 5, 2, '2008-04-12', '04:20', 11.6),
('Ти си ми всичко', 9, 5, 3, 2, '2010-08-05', '03:35', 6.7),
('Има любов', 10, 5, 3, 2, '2015-09-22', '04:10', 3.2),
('Няма да ми мине', 1, 3, 1, 1, '2019-03-08', '03:45', 22.1),
('Само за теб', 2, 4, 1, 1, '2020-06-18', '03:25', 10.5),
('Детелини', 4, 4, 3, 2, '1975-07-14', '04:00', 0.8),
('Обичам те', 5, 4, 3, 2, '1990-10-25', '03:55', 1.9),
('Нека бъде рок', 6, 3, 3, 3, '2008-01-15', '03:30', 2.4),
('Новото поколение', 7, 2, 4, 2, '2001-05-30', '04:15', 5.8),
('Недей', 8, 5, 5, 2, '2012-07-07', '03:40', 9.3),
('Още от теб', 9, 5, 3, 2, '2011-08-19', '04:05', 4.6),
('Знам', 10, 5, 3, 2, '2018-12-05', '03:50', 2.1),
('Не пропускай', 1, 4, 1, 1, '2020-03-22', '03:45', 11.2),
('Камино', 8, 5, 5, 2, '2015-06-15', '03:30', 7.5),
('Невъзможни сме сами', 9, 5, 3, 2, '2013-07-20', '03:45', 3.8),
('Ти си самият блус', 10, 5, 3, 2, '2019-12-01', '04:00', 1.8),
('Панелен блок', 6, 3, 3, 3, '2006-05-10', '03:35', 3.4),
('Една българска роза', 4, 4, 3, 2, '1978-08-30', '04:20', 1.2),
('Синева', 5, 4, 3, 2, '1988-11-15', '03:50', 1.5),
('Жива рана', 7, 2, 4, 2, '2002-02-28', '04:10', 6.9),
('Дали това любов е', 8, 5, 5, 2, '2009-04-12', '03:40', 8.6),
('Някой ден', 9, 5, 3, 2, '2012-08-05', '03:55', 5.7),
('Ти ме разби', 10, 5, 3, 2, '2017-09-22', '04:15', 2.8);