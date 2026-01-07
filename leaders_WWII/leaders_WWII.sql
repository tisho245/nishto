CREATE TABLE countries (
    country_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    capital VARCHAR(100),
    population_1940 INT,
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

INSERT INTO countries (name, capital, population_1940, system_of_government) VALUES
('Germany', 'Berlin', 69800000, 'Nazi Dictatorship'),
('Soviet Union', 'Moscow', 170600000, 'Communist State'),
('United Kingdom', 'London', 48226000, 'Constitutional Monarchy'),
('United States', 'Washington D.C.', 132122000, 'Federal Republic'),
('Japan', 'Tokyo', 73075000, 'Constitutional Monarchy'),
('Italy', 'Rome', 43800000, 'Fascist Dictatorship'),
('France', 'Paris', 41700000, 'Republic/Vichy Regime'),
('Poland', 'Warsaw', 35100000, 'Republic/Occupied'),
('China', 'Chongqing/Nanjing', 466000000, 'Republic/Occupied'),
('Canada', 'Ottawa', 11500000, 'Constitutional Monarchy'),
('Australia', 'Canberra', 7000000, 'Constitutional Monarchy'),
('Yugoslavia', 'Belgrade', 15500000, 'Constitutional Monarchy/Occupied'),
('Romania', 'Bucharest', 15900000, 'Constitutional Monarchy/Dictatorship'),
('Hungary', 'Budapest', 9320000, 'Regency'),
('Finland', 'Helsinki', 3700000, 'Republic');

INSERT INTO political_parties (name, ideology, founded_year, country_id) VALUES
('Nazi Party', 'National Socialism', 1920, 1),
('Communist Party', 'Communism', 1912, 2),
('Conservative Party', 'Conservatism', 1834, 3),
('Democratic Party', 'Liberalism', 1828, 4),
('Imperial Rule Assistance Association', 'Japanese Nationalism', 1940, 5),
('National Fascist Party', 'Fascism', 1921, 6),
('Vichy French State', 'Collaborationism', 1940, 7),
('Kuomintang', 'Chinese Nationalism', 1912, 9),
('Liberal Party', 'Liberalism', 1867, 10),
('Labor Party', 'Social Democracy', 1901, 11),
('Yugoslav National Movement', 'Fascism', 1935, 12),
('Iron Guard', 'Fascism', 1927, 13),
('Party of Hungarian Life', 'Hungarian Nationalism', 1939, 14),
('Social Democratic Party', 'Social Democracy', 1899, 15);

INSERT INTO leaders (first_name, last_name, birth_date, death_date, country_id, party_id, position, term_start, term_end) VALUES
('Adolf', 'Hitler', '1889-04-20', '1945-04-30', 1, 1, 'Führer', '1934-08-02', '1945-04-30'),
('Joseph', 'Stalin', '1878-12-18', '1953-03-05', 2, 2, 'General Secretary', '1922-04-03', '1953-03-05'),
('Winston', 'Churchill', '1874-11-30', '1965-01-24', 3, 3, 'Prime Minister', '1940-05-10', '1945-07-26'),
('Franklin D.', 'Roosevelt', '1882-01-30', '1945-04-12', 4, 4, 'President', '1933-03-04', '1945-04-12'),
('Harry S.', 'Truman', '1884-05-08', '1972-12-26', 4, 4, 'President', '1945-04-12', '1953-01-20'),
('Hirohito', 'Emperor', '1901-04-29', '1989-01-07', 5, 5, 'Emperor', '1926-12-25', '1989-01-07'),
('Benito', 'Mussolini', '1883-07-29', '1945-04-28', 6, 6, 'Il Duce', '1922-10-31', '1943-07-25'),
('Philippe', 'Pétain', '1856-04-24', '1951-07-23', 7, 7, 'Chief of State', '1940-07-11', '1944-08-20'),
('Charles', 'de Gaulle', '1890-11-22', '1970-11-09', 7, NULL, 'Leader of Free France', '1940-06-18', '1944-09-03'),
('Chiang', 'Kai-shek', '1887-10-31', '1975-04-05', 9, 8, 'President', '1928-10-10', '1949-12-21'),
('William Lyon', 'Mackenzie King', '1874-12-17', '1950-07-22', 10, 9, 'Prime Minister', '1935-10-23', '1948-11-15'),
('John', 'Curtin', '1885-01-08', '1945-07-05', 11, 10, 'Prime Minister', '1941-10-07', '1945-07-05'),
('Josip', 'Broz Tito', '1892-05-07', '1980-05-04', 12, NULL, 'Prime Minister', '1944-11-29', '1963-06-19'),
('Ion', 'Antonescu', '1882-06-15', '1946-06-01', 13, NULL, 'Conducător', '1940-09-06', '1944-08-23'),
('Miklós', 'Horthy', '1868-06-18', '1957-02-09', 14, NULL, 'Regent', '1920-03-01', '1944-10-16'),
('Carl Gustaf', 'Mannerheim', '1867-06-04', '1951-01-27', 15, NULL, 'President', '1944-08-04', '1946-03-11'),
('Hermann', 'Göring', '1893-01-12', '1946-10-15', 1, 1, 'Reichsmarschall', '1935-04-10', '1945-04-23'),
('Vyacheslav', 'Molotov', '1890-03-09', '1986-11-08', 2, 2, 'Foreign Minister', '1939-05-03', '1949-03-04'),
('Clement', 'Attlee', '1883-01-03', '1967-10-08', 3, NULL, 'Prime Minister', '1945-07-26', '1951-10-26'),
('Hideki', 'Tojo', '1884-12-30', '1948-12-23', 5, 5, 'Prime Minister', '1941-10-17', '1944-07-22');