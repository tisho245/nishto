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
    release_date DATE,
    duration TIME,
    views_millions DECIMAL(10,2),
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id),
    FOREIGN KEY (composer_id) REFERENCES composers(composer_id),
    FOREIGN KEY (label_id) REFERENCES record_labels(label_id)
);

INSERT INTO record_labels (name, founded_year, owner) VALUES
('Пайнер', 1990, 'Митко Димитров'),
('Ара Мюзик', 1997, 'Росен Стоев'),
('Диапазон Рекърдс', 1994, 'Димитър Андонов'),
('Вирджиния Рекърдс', 1995, 'Станислав Захариев');

INSERT INTO artists (stage_name, real_name, birth_date, nationality) VALUES
('Азис', 'Васил Боянов', '1978-03-07', 'Bulgarian'),
('Галена', 'Галина Иванова', '1985-05-21', 'Bulgarian'),
('Преслава', 'Петя Колева', '1984-06-26', 'Bulgarian'),
('Фики', 'Фикрет Пилиев', '1995-09-02', 'Bulgarian'),
('Деси Слава', 'Десислава Донева', '1979-03-07', 'Bulgarian'),
('Анелия', 'Анелия Георгиева', '1982-07-01', 'Bulgarian'),
('Емилия', 'Емилия Башур', '1982-03-21', 'Bulgarian'),
('Цветелина Янева', 'Цветелина Янева', '1989-10-05', 'Bulgarian');

INSERT INTO composers (first_name, last_name, birth_date, nationality) VALUES
('Николай', 'Пращинков', '1970-01-15', 'Bulgarian'),
('Мартин', 'Биолчев', '1975-06-22', 'Bulgarian'),
('Велислав', 'Драганински', '1968-03-30', 'Bulgarian'),
('Джордан', 'Желев', '1972-11-08', 'Bulgarian');

INSERT INTO songs (title, artist_id, composer_id, label_id, release_date, duration, views_millions) VALUES
('Сен Тропе', 1, 1, 1, '2018-06-15', '03:45', 25.5),
('Хавана Тропикана', 2, 2, 1, '2019-07-20', '03:30', 18.2),
('Пиян', 3, 3, 1, '2017-12-01', '04:15', 15.8),
('Губя контрол', 4, 1, 1, '2020-05-10', '03:55', 12.4),
('Ало, шефе', 5, 4, 2, '2019-08-30', '03:40', 9.7),
('Погледни ме в очите', 6, 2, 3, '2018-11-15', '04:05', 14.3),
('Грешна стъпка', 7, 3, 4, '2020-02-28', '03:50', 8.9),
('Две сърца', 8, 4, 1, '2019-04-12', '04:20', 11.6),
('Микс от емоции', 2, 1, 1, '2020-08-05', '03:35', 16.7),
('Да ти се доказвам', 3, 2, 1, '2018-09-22', '04:10', 13.2),
('Няма да ми мине', 1, 3, 1, '2019-03-08', '03:45', 22.1),
('Само за теб', 4, 4, 1, '2020-06-18', '03:25', 10.5),
('Изпий ме цялата', 5, 1, 2, '2018-07-14', '04:00', 7.8),
('С други думи', 6, 2, 3, '2019-10-25', '03:55', 12.9),
('Като на 17', 7, 3, 4, '2020-01-15', '03:30', 9.4),
('Нека да е тайно', 8, 4, 1, '2019-05-30', '04:15', 10.8),
('Златните момчета', 1, 1, 1, '2020-07-07', '03:40', 19.3),
('Дяволът ме кара', 2, 2, 1, '2018-08-19', '04:05', 15.6),
('Тук и сега', 3, 3, 1, '2019-12-05', '03:50', 14.1),
('Не пропускай', 4, 4, 1, '2020-03-22', '03:45', 11.2);
