
-- Create Database
CREATE DATABASE IF NOT EXISTS SuperheroDB;
USE SuperheroDB;

-- Table: Superheroes
CREATE TABLE Superheroes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    real_name VARCHAR(100),
    universe VARCHAR(50),
    first_appearance VARCHAR(255),
    alignment VARCHAR(20),
    strength INT,
    agility INT,
    intelligence INT,
    durability INT,
    speed INT,
    power INT,
    combat INT,
    image_url TEXT,
    description TEXT,
    affiliation VARCHAR(100)
);

-- Table: Abilities
CREATE TABLE Abilities (
    id INT AUTO_INCREMENT PRIMARY KEY,
    hero_id INT,
    ability_name VARCHAR(100),
    description TEXT,
    FOREIGN KEY (hero_id) REFERENCES Superheroes(id) ON DELETE CASCADE
);

-- Insert Superheroes
INSERT INTO Superheroes (name, real_name, universe, first_appearance, alignment, strength, agility, intelligence, durability, speed, power, combat, description, affiliation)
VALUES
("Superman", "Clark Kent", "DC", "Man of Steel (2013)", "Hero", 100, 95, 85, 100, 95, 100, 85, "Kryptonian with super strength, flight, laser vision.", "Justice League"),
("Batman", "Bruce Wayne", "DC", "Batman Begins (2005)", "Hero", 40, 80, 100, 60, 70, 30, 100, "World's greatest detective and martial artist.", "Justice League"),
("Spider-Man", "Peter Parker", "Marvel", "Spider-Man: Homecoming (2017)", "Hero", 55, 90, 85, 60, 80, 60, 75, "Teen with spider abilities from a radioactive bite.", "Avengers"),
("Iron Man", "Tony Stark", "Marvel", "Iron Man (2008)", "Hero", 60, 70, 100, 70, 75, 85, 80, "Genius billionaire with advanced armor.", "Avengers"),
("Captain America", "Steve Rogers", "Marvel", "Captain America: The First Avenger (2011)", "Hero", 70, 80, 75, 80, 70, 50, 90, "Super soldier with indestructible shield.", "Avengers"),
("Wonder Woman", "Diana Prince", "DC", "Wonder Woman (2017)", "Hero", 90, 85, 80, 95, 80, 90, 85, "Amazonian warrior princess.", "Justice League"),
("Black Panther", "T'Challa", "Marvel", "Black Panther (2018)", "Hero", 75, 85, 90, 80, 85, 60, 80, "King of Wakanda with enhanced abilities.", "Avengers"),
("Thor", "Thor Odinson", "Marvel", "Thor (2011)", "Hero", 95, 80, 70, 90, 85, 95, 85, "God of Thunder from Asgard.", "Avengers"),
("Hulk", "Bruce Banner", "Marvel", "The Incredible Hulk (2008)", "Hero", 100, 70, 90, 100, 60, 85, 80, "Scientist turned green rage monster.", "Avengers"),
("Doctor Strange", "Stephen Strange", "Marvel", "Doctor Strange (2016)", "Hero", 45, 60, 100, 65, 70, 100, 65, "Master of the mystic arts.", "Avengers"),
("Homelander", "John", "Amazon", "The Boys (2019)", "Anti-Hero", 95, 85, 60, 95, 85, 90, 80, "Powerful and unstable hero from Vought.", "The Seven"),
("Deadpool", "Wade Wilson", "Marvel", "Deadpool (2016)", "Anti-Hero", 65, 85, 70, 90, 80, 60, 90, "Regenerating mercenary with a mouth.", "X-Force"),
("The Flash", "Barry Allen", "DC", "The Flash (2014)", "Hero", 60, 100, 85, 70, 100, 70, 80, "Fastest man alive.", "Justice League"),
("Green Lantern", "Hal Jordan", "DC", "Green Lantern (2011)", "Hero", 75, 70, 80, 75, 70, 90, 70, "Intergalactic police with power ring.", "Justice League"),
("Aquaman", "Arthur Curry", "DC", "Aquaman (2018)", "Hero", 90, 70, 70, 90, 70, 85, 75, "Atlantean king with sea control.", "Justice League"),
("Vision", "Vision", "Marvel", "Avengers: Age of Ultron (2015)", "Hero", 85, 80, 90, 85, 85, 90, 80, "Synthezoid with Mind Stone.", "Avengers"),
("Scarlet Witch", "Wanda Maximoff", "Marvel", "Avengers: Age of Ultron (2015)", "Hero", 60, 75, 85, 70, 75, 100, 75, "Reality-warping powers.", "Avengers"),
("Star-Lord", "Peter Quill", "Marvel", "Guardians of the Galaxy (2014)", "Hero", 60, 70, 80, 60, 70, 50, 70, "Half-celestial space outlaw.", "Guardians"),
("Gamora", "Gamora", "Marvel", "Guardians of the Galaxy (2014)", "Hero", 70, 85, 75, 75, 75, 60, 85, "Deadliest woman in the galaxy.", "Guardians"),
("Rocket Raccoon", "Rocket", "Marvel", "Guardians of the Galaxy (2014)", "Hero", 40, 85, 90, 55, 80, 60, 80, "Genetically modified raccoon.", "Guardians"),
("Groot", "Groot", "Marvel", "Guardians of the Galaxy (2014)", "Hero", 80, 60, 60, 90, 50, 70, 60, "Tree-like being with regeneration.", "Guardians"),
("Loki", "Loki Laufeyson", "Marvel", "Thor (2011)", "Villain", 60, 75, 95, 60, 75, 90, 70, "God of mischief and illusions.", "None"),
("Black Widow", "Natasha Romanoff", "Marvel", "Iron Man 2 (2010)", "Hero", 45, 85, 85, 55, 75, 30, 90, "Elite spy and martial artist.", "Avengers"),
("Shazam", "Billy Batson", "DC", "Shazam! (2019)", "Hero", 90, 70, 65, 85, 80, 85, 75, "Teen turned magical powerhouse.", "Justice League"),
("Ant-Man", "Scott Lang", "Marvel", "Ant-Man (2015)", "Hero", 40, 80, 80, 60, 85, 70, 70, "Can shrink, grow, and talk to ants.", "Avengers"),
("Wolverine", "Logan", "Marvel", "X-Men (2000)", "Hero", 85, 75, 65, 95, 75, 50, 90, "Regenerating mutant with claws.", "X-Men"),
("Professor X", "Charles Xavier", "Marvel", "X-Men (2000)", "Hero", 20, 30, 100, 40, 30, 100, 30, "Telepathic leader of X-Men.", "X-Men"),
("Magneto", "Erik Lehnsherr", "Marvel", "X-Men (2000)", "Villain", 75, 60, 90, 70, 60, 95, 65, "Master of magnetism.", "Brotherhood"),
("Daredevil", "Matt Murdock", "Marvel", "Daredevil (2015)", "Hero", 55, 85, 80, 60, 70, 40, 85, "Blind lawyer with heightened senses.", "Defenders"),
("Moon Knight", "Marc Spector", "Marvel", "Moon Knight (2022)", "Anti-Hero", 65, 75, 70, 65, 70, 60, 80, "Multiple personalities and mystical powers.", "None");
