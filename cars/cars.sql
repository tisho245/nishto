CREATE TABLE manufacturers (
    manufacturer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(50),
    founded_year INT,
    headquarters VARCHAR(100)
);

CREATE TABLE models (
    model_id INT PRIMARY KEY AUTO_INCREMENT,
    manufacturer_id INT,
    name VARCHAR(100) NOT NULL,
    class VARCHAR(50),
    body_type VARCHAR(50),
    first_production_year INT,
    FOREIGN KEY (manufacturer_id) REFERENCES manufacturers(manufacturer_id)
);

CREATE TABLE cars (
    car_id INT PRIMARY KEY AUTO_INCREMENT,
    model_id INT,
    year INT,
    engine_type VARCHAR(50),
    engine_size DECIMAL(3,1),
    horsepower INT,
    transmission VARCHAR(20),
    fuel_type VARCHAR(20),
    price_usd DECIMAL(10,2),
    mileage INT,
    color VARCHAR(30),
    FOREIGN KEY (model_id) REFERENCES models(model_id)
);

INSERT INTO manufacturers (name, country, founded_year, headquarters) VALUES
('BMW', 'Germany', 1916, 'Munich'),
('Mercedes-Benz', 'Germany', 1926, 'Stuttgart'),
('Audi', 'Germany', 1909, 'Ingolstadt'),
('Toyota', 'Japan', 1937, 'Toyota City'),
('Honda', 'Japan', 1948, 'Tokyo'),
('Ford', 'USA', 1903, 'Dearborn'),
('Chevrolet', 'USA', 1911, 'Detroit'),
('Volkswagen', 'Germany', 1937, 'Wolfsburg'),
('Porsche', 'Germany', 1931, 'Stuttgart'),
('Tesla', 'USA', 2003, 'Austin');

INSERT INTO models (manufacturer_id, name, class, body_type, first_production_year) VALUES
(1, '3 Series', 'Luxury', 'Sedan', 1975),
(1, 'X5', 'Luxury', 'SUV', 1999),
(2, 'C-Class', 'Luxury', 'Sedan', 1993),
(2, 'G-Class', 'Luxury', 'SUV', 1979),
(3, 'A4', 'Luxury', 'Sedan', 1994),
(3, 'Q7', 'Luxury', 'SUV', 2005),
(4, 'Camry', 'Midsize', 'Sedan', 1982),
(4, 'RAV4', 'Compact', 'SUV', 1994),
(5, 'Civic', 'Compact', 'Sedan', 1972),
(5, 'CR-V', 'Compact', 'SUV', 1995),
(6, 'Mustang', 'Sports', 'Coupe', 1964),
(6, 'F-150', 'Pickup', 'Truck', 1975),
(7, 'Corvette', 'Sports', 'Coupe', 1953),
(7, 'Silverado', 'Pickup', 'Truck', 1998),
(8, 'Golf', 'Compact', 'Hatchback', 1974),
(8, 'Tiguan', 'Compact', 'SUV', 2007),
(9, '911', 'Sports', 'Coupe', 1963),
(9, 'Cayenne', 'Luxury', 'SUV', 2002),
(10, 'Model 3', 'Electric', 'Sedan', 2017),
(10, 'Model Y', 'Electric', 'SUV', 2020);

INSERT INTO cars (model_id, year, engine_type, engine_size, horsepower, transmission, fuel_type, price_usd, mileage, color) VALUES
(1, 2023, 'I6 Turbo', 3.0, 382, 'Automatic', 'Gasoline', 58000.00, 0, 'Alpine White'),
(2, 2023, 'V8 Turbo', 4.4, 523, 'Automatic', 'Gasoline', 85000.00, 0, 'Black Sapphire'),
(3, 2023, 'I4 Turbo', 2.0, 255, 'Automatic', 'Gasoline', 45000.00, 0, 'Obsidian Black'),
(4, 2023, 'V8 Turbo', 4.0, 577, 'Automatic', 'Gasoline', 135000.00, 0, 'Iridium Silver'),
(5, 2023, 'I4 Turbo', 2.0, 261, 'Automatic', 'Gasoline', 42000.00, 0, 'Quantum Gray'),
(6, 2023, 'V6 Turbo', 3.0, 335, 'Automatic', 'Gasoline', 65000.00, 0, 'Navarra Blue'),
(7, 2023, 'I4', 2.5, 203, 'Automatic', 'Gasoline', 28000.00, 0, 'Celestial Silver'),
(8, 2023, 'I4', 2.5, 203, 'Automatic', 'Gasoline', 30000.00, 0, 'Blueprint'),
(9, 2023, 'I4 Turbo', 1.5, 180, 'CVT', 'Gasoline', 25000.00, 0, 'Sonic Gray'),
(10, 2023, 'I4 Turbo', 1.5, 190, 'CVT', 'Gasoline', 28000.00, 0, 'Crystal Black'),
(11, 2023, 'V8', 5.0, 460, 'Manual', 'Gasoline', 55000.00, 0, 'Race Red'),
(12, 2023, 'V8', 5.0, 400, 'Automatic', 'Gasoline', 58000.00, 0, 'Oxford White'),
(13, 2023, 'V8', 6.2, 495, 'Manual', 'Gasoline', 65000.00, 0, 'Torch Red'),
(14, 2023, 'V8', 5.3, 355, 'Automatic', 'Gasoline', 52000.00, 0, 'Summit White'),
(15, 2023, 'I4 Turbo', 2.0, 228, 'Automatic', 'Gasoline', 32000.00, 0, 'Deep Black'),
(16, 2023, 'I4 Turbo', 2.0, 184, 'Automatic', 'Gasoline', 35000.00, 0, 'Pure White'),
(17, 2023, 'Flat-6 Turbo', 3.0, 443, 'PDK', 'Gasoline', 115000.00, 0, 'Guards Red'),
(18, 2023, 'V8 Turbo', 4.0, 541, 'Automatic', 'Gasoline', 95000.00, 0, 'Jet Black'),
(19, 2023, 'Electric', NULL, 283, 'Automatic', 'Electric', 48000.00, 0, 'Pearl White'),
(20, 2023, 'Electric', NULL, 384, 'Automatic', 'Electric', 55000.00, 0, 'Midnight Silver'),
(1, 2020, 'I6 Turbo', 3.0, 382, 'Automatic', 'Gasoline', 38000.00, 35000, 'Black'),
(2, 2019, 'V8 Turbo', 4.4, 523, 'Automatic', 'Gasoline', 55000.00, 45000, 'White'),
(3, 2021, 'I4 Turbo', 2.0, 255, 'Automatic', 'Gasoline', 35000.00, 25000, 'Silver'),
(4, 2018, 'V8 Turbo', 4.0, 577, 'Automatic', 'Gasoline', 95000.00, 50000, 'Black'),
(5, 2020, 'I4 Turbo', 2.0, 261, 'Automatic', 'Gasoline', 32000.00, 40000, 'Blue'),
(6, 2019, 'V6 Turbo', 3.0, 335, 'Automatic', 'Gasoline', 45000.00, 55000, 'Gray'),
(7, 2021, 'I4', 2.5, 203, 'Automatic', 'Gasoline', 22000.00, 30000, 'Red'),
(8, 2020, 'I4', 2.5, 203, 'Automatic', 'Gasoline', 24000.00, 35000, 'Silver'),
(9, 2021, 'I4 Turbo', 1.5, 180, 'CVT', 'Gasoline', 20000.00, 25000, 'White'),
(10, 2019, 'I4 Turbo', 1.5, 190, 'CVT', 'Gasoline', 21000.00, 45000, 'Blue');