CREATE TABLE cars (
    id SERIAL PRIMARY KEY,                                       
    brand VARCHAR(100) NOT NULL,
    model VARCHAR(100) NOT NULL,
    release_year INT NOT NULL,
    vin VARCHAR(17) UNIQUE CHECK (CHAR_LENGTH(vin) <= 17),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    engine_capacity DECIMAL(3, 1) CHECK (engine_capacity > 0.5),
    mileage INT,
    is_customs_cleared BOOLEAN,
    price DECIMAL(10, 2),
    description TEXT,
    is_sold BOOLEAN DEFAULT FALSE
);


INSERT INTO cars (brand, model, release_year, vin, engine_capacity, mileage, is_customs_cleared, price, description, is_sold) 
VALUES 
('BMW', 'M5', 2021, 'WBA12345678901234', 4.4, 45000, TRUE, 85000.00, 'იდეალურ მდგომარეობაში', FALSE),
('Mercedes-Benz', 'E 300', 2020, 'WDD12345678901235', 2.0, 60000, TRUE, 42000.00, 'სრული კომპლექტაცია', FALSE),
('Toyota', 'Camry', 2019, 'JTJ12345678901236', 2.5, 80000, TRUE, 23500.00, 'ეკონომიური და საიმედო', TRUE),
('Audi', 'RS6', 2022, 'WAU12345678901237', 4.0, 20000, FALSE, 110000.00, 'ახალი ჩამოყვანილი', FALSE),
('Ford', 'Mustang', 2018, '1FA12345678901238', 5.0, 75000, TRUE, 29000.00, 'V8 ძრავით', FALSE),
('Porsche', '911 Carrera', 2023, 'WP012345678901239', 3.0, 5000, FALSE, 145000.00, 'სასწრაფოდ!', FALSE),
('Honda', 'Civic', 2017, 'HG112345678901240', 1.5, 110000, TRUE, 12500.00, 'ყოველდღიური მანქანა', TRUE),
('Volkswagen', 'Golf R', 2021, 'WVW12345678901241', 2.0, 35000, TRUE, 38000.00, 'სრული ამძრაობით (AWD)', FALSE),
('Subaru', 'Impreza WRX', 2016, 'JF112345678901242', 2.5, 130000, TRUE, 16000.00, 'კარგ მდგომარეობაში', FALSE),
('Hyundai', 'Elantra', 2020, 'KMH12345678901243', 2.0, 50000, TRUE, 15500.00, 'მინიმალური დაზიანებით', FALSE);


SELECT * FROM cars;
SELECT brand, model, release_year AS წელი, price AS ფასი FROM cars;
SELECT * FROM cars WHERE brand = 'BMW';