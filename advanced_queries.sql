CREATE DATABASE hello_advanced_sql0326;

USE hello_advanced_sql0326;

CREATE TABLE manufacturer
(
    id           INT          NOT NULL AUTO_INCREMENT,
    company_name VARCHAR(100) NOT NULL,
    country      VARCHAR(50),
    PRIMARY KEY (id)
);

CREATE TABLE robot
(
    serial_code     VARCHAR(10) NOT NULL,
    robot_name      VARCHAR(100),
    manufacturer_id INT,
    robot_type      VARCHAR(50),
    PRIMARY KEY (serial_code),
    FOREIGN KEY (manufacturer_id) REFERENCES manufacturer (id)
);

CREATE TABLE mission_log
(
    id           INT NOT NULL AUTO_INCREMENT,
    robot_code   VARCHAR(10),
    mission_name VARCHAR(100),
    score        INT,
    mission_date DATE,
    PRIMARY KEY (id),
    FOREIGN KEY (robot_code) REFERENCES robot (serial_code)
);

INSERT INTO manufacturer (company_name, country)
VALUES ('NovaDyne', 'Japan'),
       ('IronPulse', 'Germany'),
       ('QuantumForge', 'USA');
INSERT INTO manufacturer (company_name, country)
VALUES
       ('QuantumPower', 'USA');

INSERT INTO robot (serial_code, robot_name, manufacturer_id, robot_type)
VALUES ('RX-100', 'atlas', 1, 'Explorer'),
       ('RX-101', 'Nova', 1, 'Explorer'),
       ('IP-200', 'Titan', 2, 'Heavy Lifter'),
       ('IP-201', 'Bolt', 2, 'Speed Runner'),
       ('QF-300', 'Sage', 3, 'Analyst'),
       ('QF-301', 'Echo', 3, 'Explorer');

INSERT INTO mission_log (robot_code, mission_name, score, mission_date)
VALUES ('RX-100', 'Volcano Recon', 95, '2025-03-10'),
       ('RX-100', 'Deep Sea Dive', 88, '2025-04-02'),
       ('RX-101', 'Arctic Survey', 76, '2025-03-15'),
       ('IP-200', 'Bridge Construction', 91, '2025-03-20'),
       ('IP-200', 'Rubble Clearing', 84, '2025-04-05'),
       ('IP-201', 'Speed Trial Alpha', 99, '2025-03-22'),
       ('QF-300', 'Data Crunch 9000', 67, '2025-04-01'),
       ('QF-300', 'Pattern Analysis', 73, '2025-04-10'),
       ('QF-301', 'Canyon Mapping', 82, '2025-03-28');



SELECT *
FROM manufacturer;

SELECT robot_code, COUNT(*) AS total_missions
FROM mission_log
GROUP BY robot_code;

SELECT robot_code, AVG(score) AS avg_score
FROM mission_log
GROUP BY robot_code;

SELECT robot_code, AVG(score) AS avg_score
FROM mission_log
GROUP BY robot_code
HAVING AVG(score) > 80;

SELECT robot_code, SUM(score) AS total_score, COUNT(*) AS total_missions, AVG(score) AS avg_score
FROM mission_log
WHERE robot_code = 'RX-100'
GROUP BY robot_code;

SELECT robot_code, mission_name, score AS best_score FROM mission_log ORDER BY score DESC  LIMIT 1;

SELECT * FROM robot ORDER BY robot_name ASC;
SELECT * FROM robot;

# SELECT * FROM mission_log WHERE score = (SELECT MAX(score));

SELECT * FROM mission_log;


SELECT * FROM mission_log WHERE mission_name LIKE '%Clear_ng%';

SELECT * FROM mission_log WHERE score BETWEEN 80 AND 95;

SELECT * FROM mission_log WHERE mission_date BETWEEN ' 2025-03-1' AND '2025-03-31' AND robot_code = 'IP-200';


SELECT * FROM mission_log WHERE mission_date < '2025-04-10' ORDER BY mission_date ASC;

SELECT DISTINCT robot_code FROM mission_log;



SELECT robot.serial_code, robot.robot_name , manufacturer.company_name, manufacturer.country FROM robot INNER JOIN manufacturer on robot.manufacturer_id = manufacturer.id;


SELECT * FROM manufacturer INNER JOIN robot ON robot.manufacturer_id = manufacturer.id;
SELECT * FROM manufacturer  LEFT JOIN robot ON robot.manufacturer_id = manufacturer.id;



