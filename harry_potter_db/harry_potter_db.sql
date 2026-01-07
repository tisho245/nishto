
-- Harry Potter Universe Database

CREATE DATABASE IF NOT EXISTS HarryPotterDB;
USE HarryPotterDB;

-- Таблица за домовете в Хогуортс
CREATE TABLE Houses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    founder VARCHAR(100),
    mascot VARCHAR(50),
    colors VARCHAR(50)
);

INSERT INTO Houses (name, founder, mascot, colors) VALUES
('Gryffindor', 'Godric Gryffindor', 'Lion', 'Scarlet and Gold'),
('Hufflepuff', 'Helga Hufflepuff', 'Badger', 'Yellow and Black'),
('Ravenclaw', 'Rowena Ravenclaw', 'Eagle', 'Blue and Bronze'),
('Slytherin', 'Salazar Slytherin', 'Serpent', 'Green and Silver');

-- Таблица за ученици
CREATE TABLE Wizards (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    house_id INT,
    blood_status VARCHAR(50),
    role VARCHAR(50),
    FOREIGN KEY (house_id) REFERENCES Houses(id)
);

INSERT INTO Wizards (name, house_id, blood_status, role) VALUES
('Harry Potter', 1, 'Half-blood', 'Student'),
('Hermione Granger', 1, 'Muggle-born', 'Student'),
('Ron Weasley', 1, 'Pure-blood', 'Student'),
('Draco Malfoy', 4, 'Pure-blood', 'Student'),
('Luna Lovegood', 3, 'Pure-blood', 'Student'),
('Cedric Diggory', 2, 'Pure-blood', 'Student'),
('Neville Longbottom', 1, 'Pure-blood', 'Student'),
('Cho Chang', 3, 'Unknown', 'Student'),
('Pansy Parkinson', 4, 'Pure-blood', 'Student'),
('Susan Bones', 2, 'Half-blood', 'Student');

-- Таблица за преподаватели
CREATE TABLE Professors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    subject VARCHAR(100),
    house_id INT,
    FOREIGN KEY (house_id) REFERENCES Houses(id)
);

INSERT INTO Professors (name, subject, house_id) VALUES
('Severus Snape', 'Potions', 4),
('Minerva McGonagall', 'Transfiguration', 1),
('Filius Flitwick', 'Charms', 3),
('Pomona Sprout', 'Herbology', 2),
('Remus Lupin', 'Defence Against the Dark Arts', 1),
('Gilderoy Lockhart', 'Defence Against the Dark Arts', 3);

-- Таблица за магии
CREATE TABLE Spells (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    type VARCHAR(50),
    effect TEXT
);

INSERT INTO Spells (name, type, effect) VALUES
('Expelliarmus', 'Charm', 'Disarms your opponent'),
('Lumos', 'Charm', 'Creates light at the tip of the wand'),
('Avada Kedavra', 'Curse', 'Causes instant death'),
('Expecto Patronum', 'Charm', 'Summons a Patronus'),
('Alohomora', 'Charm', 'Opens locked objects'),
('Crucio', 'Curse', 'Inflicts unbearable pain'),
('Imperio', 'Curse', 'Controls another person'),
('Accio', 'Charm', 'Summons objects'),
('Stupefy', 'Charm', 'Stuns the target'),
('Protego', 'Charm', 'Shields the caster');

