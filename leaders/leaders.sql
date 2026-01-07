CREATE TABLE countries (
    country_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    capital VARCHAR(100),
    population INT,
    system_of_government VARCHAR(100)
);

CREATE TABLE political_parties (
    party_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    ideology VARCHAR(100),
    founded_year INT,
    country_id INT,
    FOREIGN KEY (country_id) REFERENCES countries(country_id)
);

CREATE TABLE leaders (
    leader_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    death_date DATE,
    country_id INT,
    party_id INT,
    position VARCHAR(100),
    term_start DATE,
    term_end DATE,
    FOREIGN KEY (country_id) REFERENCES countries(country_id),
    FOREIGN KEY (party_id) REFERENCES political_parties(party_id)
);

-- Вмъкване на съвременни данни за 2025 г.

INSERT INTO countries (name, capital, population, system_of_government) VALUES
('United States', 'Washington D.C.', 333000000, 'Federal Republic'),
('Russia', 'Moscow', 145805947, 'Federal Republic'),
('China', 'Beijing', 1444216107, 'One-Party State'),
('India', 'New Delhi', 1393409038, 'Federal Republic'),
('Germany', 'Berlin', 83149300, 'Parliamentary Republic'),
('Brazil', 'Brasília', 213993437, 'Presidential Republic'),
('United Kingdom', 'London', 67886011, 'Constitutional Monarchy'),
('France', 'Paris', 67391582, 'Semi-Presidential Republic'),
('Canada', 'Ottawa', 38005238, 'Constitutional Monarchy'),
('Australia', 'Canberra', 25762500, 'Constitutional Monarchy');

-- Политически партии за 2025 г.

INSERT INTO political_parties (name, ideology, founded_year, country_id) VALUES
('Democratic Party', 'Liberalism', 1828, 1),
('Republican Party', 'Conservatism', 1854, 1),
('United Russia', 'Russian Nationalism', 2001, 2),
('Communist Party of China', 'Communism', 1921, 3),
('Indian National Congress', 'Social Democracy', 1885, 4),
('BJP', 'Hindu Nationalism', 1980, 4),
('Social Democratic Party of Germany', 'Social Democracy', 1863, 5),
('Workers’ Party', 'Socialism', 1980, 6),
('Conservative Party', 'Conservatism', 1834, 7),
('La République En Marche!', 'Progressivism', 2016, 8),
('Liberal Party of Canada', 'Liberalism', 1867, 9),
('Australian Labor Party', 'Social Democracy', 1901, 10);

-- Лидери за 2025 г.

INSERT INTO leaders (first_name, last_name, birth_date, death_date, country_id, party_id, position, term_start, term_end) VALUES
('Joe', 'Biden', '1942-11-20', NULL, 1, 1, 'President', '2021-01-20', NULL),
('Vladimir', 'Putin', '1952-10-07', NULL, 2, 1, 'President', '2000-05-07', NULL),
('Xi', 'Jinping', '1953-06-15', NULL, 3, 3, 'President', '2013-03-14', NULL),
('Narendra', 'Modi', '1950-09-17', NULL, 4, 2, 'Prime Minister', '2014-05-26', NULL),
('Olaf', 'Scholz', '1958-06-14', NULL, 5, 6, 'Chancellor', '2021-12-08', NULL),
('Luiz Inácio', 'Lula da Silva', '1945-10-27', NULL, 6, 6, 'President', '2023-01-01', NULL),
('Rishi', 'Sunak', '1980-05-12', NULL, 7, 7, 'Prime Minister', '2022-10-25', NULL),
('Emmanuel', 'Macron', '1977-12-21', NULL, 8, 8, 'President', '2017-05-14', NULL),
('Justin', 'Trudeau', '1971-12-25', NULL, 9, 9, 'Prime Minister', '2015-11-04', NULL),
('Anthony', 'Albanese', '1963-03-02', NULL, 10, 10, 'Prime Minister', '2022-05-23', NULL);
