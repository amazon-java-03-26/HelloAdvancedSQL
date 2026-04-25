CREATE DATABASE hello_advanced_sql0326;

USE hello_advanced_sql0326;

CREATE TABLE depot (
    id INT NOT NULL AUTO_INCREMENT,
    depot_name VARCHAR(100) NOT NULL UNIQUE ,
    city VARCHAR(100),
    PRIMARY KEY (id)
);

CREATE TABLE vehicle (
    license_plate VARCHAR(10) NOT NULL,
    make VARCHAR(50),
    model VARCHAR(50),
    depot_id INT,
    PRIMARY KEY (license_plate),
    FOREIGN KEY (depot_id) REFERENCES depot(id)
);

CREATE TABLE trip(
    id INT NOT NULL AUTO_INCREMENT,
    driver_name VARCHAR(100),
    license_plate VARCHAR(10),
    trip_date DATE,
    distance_km INT,
    PRIMARY KEY (id),
    FOREIGN KEY (license_plate) REFERENCES vehicle(license_plate)
);


SELECT * FROM depot;

INSERT INTO depot (depot_name, city) VALUES
                                         ('North Hub', 'Chicago'),
                                         ('South Yard', 'Houston');

INSERT INTO vehicle (license_plate, make, model, depot_id) VALUES
                                                               ('ABC-1234', 'Toyota', 'Corolla', 1),
                                                               ('XYZ-9876', 'Ford', 'Transit', 2),
                                                               ('LMN-5555', 'Toyota', 'Hilux', 1);

INSERT INTO trip (driver_name, license_plate, trip_date, distance_km) VALUES
                                                                          ('Elena', 'ABC-1234', '2025-03-10', 120),
                                                                          ('Marco', 'ABC-1234', '2025-03-11', 85),
                                                                          ('Elena', 'XYZ-9876', '2025-03-12', 200),
                                                                          ('Aisha', 'LMN-5555', '2025-03-13', 95);


SELECT * FROM trip;

SELECT * FROM trip WHERE driver_name = 'Elena';

SELECT * FROM trip WHERE distance_km < 90;

SELECT  * FROM trip Where driver_name = 'Elena' AND distance_km > 150;

SELECT  * FROM trip Where driver_name = 'Marco' OR distance_km > 150;

SELECT driver_name FROM trip;


UPDATE trip  SET distance_km  = 115 WHERE id = 3;

DELETE FROM trip WHERE id  = 4;