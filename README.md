<!-- # Java Bootcamp - Week 6, Day 2: SQL Aggregation and Intermediate Queries -->

## Learning Objectives

By the end of this session, you will be able to:

- Use aggregation functions (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`) to summarize data
- Group data using `GROUP BY` and filter groups using `HAVING`
- Write intermediate-level SQL queries using logical operators (`LIKE`, `BETWEEN`, `AND`, `OR`)
- Sort and filter results with `ORDER BY` and `DISTINCT`
- Join multiple tables using `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN`

---

## 1. Theory — Aggregation & Intermediate SQL Concepts

### What is aggregation?

Aggregation means taking many rows and boiling them down to a **single summary value** — like counting, averaging, or finding a maximum.

Think of it like a robot factory report: you don't want to read every single mission log — you want the **totals**, the **averages**, and the **top performers**.

### Common aggregate functions

| **Function** | **What it does** |
|----------|-------------|
| `COUNT()` | Counts the number of rows |
| `SUM()` | Adds numeric values together |
| `AVG()` | Calculates the average of numeric values |
| `MIN()` / `MAX()` | Finds the smallest / largest value |

### Grouping and filtering groups

- **`GROUP BY`** — Splits rows into groups based on a column, then applies the aggregate to each group.
- **`HAVING`** — Filters **groups** (not individual rows). Think of it as `WHERE`, but for aggregated results.

```sql
-- Quick conceptual example
SELECT team, COUNT(*) AS members
FROM robots
GROUP BY team
HAVING COUNT(*) > 2;
```

### Logical operators

| **Operator** | **Usage** |
|----------|--------|
| `LIKE` | Pattern matching (`%` = any characters, `_` = one character) |
| `BETWEEN` | Inclusive range filter |
| `AND` / `OR` | Combine multiple conditions |

### Sorting & deduplication

| **Clause** | **Description** |
|--------|-------------|
| `ORDER BY` | Sorts results (default `ASC`, use `DESC` for descending) |
| `DISTINCT` | Removes duplicate rows from the result set |

### SQL Joins

Joins let you **combine rows from multiple tables** based on a related column (usually a foreign key).

| **Type** | **Description** |
|------|-------------|
| `INNER JOIN` | Only rows that match in **both** tables |
| `LEFT JOIN` | All rows from the **left** table + matches from the right (NULLs where no match) |
| `RIGHT JOIN` | All rows from the **right** table + matches from the left (NULLs where no match) |

Think of `INNER JOIN` like a buddy system — only robots **with** a matching manufacturer get included. `LEFT JOIN` is more inclusive: every manufacturer shows up, even if they haven't built a robot yet.

---

## 2. Live-Coding Demo — Robot Factory Database

We'll build a small database for a **robot factory** with three tables: `manufacturer`, `robot`, and `mission_log`.

### Step 1: Create the schema

```sql
-- Table for robot manufacturers
CREATE TABLE manufacturer (
    id INT NOT NULL AUTO_INCREMENT,
    company_name VARCHAR(100) NOT NULL,
    country VARCHAR(50),
    PRIMARY KEY (id)
);

-- Table for individual robots
CREATE TABLE robot (
    serial_code VARCHAR(10) NOT NULL,
    robot_name VARCHAR(100),
    manufacturer_id INT,
    robot_type VARCHAR(50),
    PRIMARY KEY (serial_code),
    FOREIGN KEY (manufacturer_id) REFERENCES manufacturer(id)
);

-- Table for mission logs
CREATE TABLE mission_log (
    id INT NOT NULL AUTO_INCREMENT,
    robot_code VARCHAR(10),
    mission_name VARCHAR(100),
    score INT,
    mission_date DATE,
    PRIMARY KEY (id),
    FOREIGN KEY (robot_code) REFERENCES robot(serial_code)
);
```

### Step 2: Seed the data

```sql
-- Insert manufacturers
INSERT INTO manufacturer (company_name, country) VALUES
('NovaDyne', 'Japan'),
('IronPulse', 'Germany'),
('QuantumForge', 'USA');

-- Insert robots
INSERT INTO robot (serial_code, robot_name, manufacturer_id, robot_type) VALUES
('RX-100', 'Atlas', 1, 'Explorer'),
('RX-101', 'Nova', 1, 'Explorer'),
('IP-200', 'Titan', 2, 'Heavy Lifter'),
('IP-201', 'Bolt', 2, 'Speed Runner'),
('QF-300', 'Sage', 3, 'Analyst'),
('QF-301', 'Echo', 3, 'Explorer');

-- Insert mission logs
INSERT INTO mission_log (robot_code, mission_name, score, mission_date) VALUES
('RX-100', 'Volcano Recon', 95, '2025-03-10'),
('RX-100', 'Deep Sea Dive', 88, '2025-04-02'),
('RX-101', 'Arctic Survey', 76, '2025-03-15'),
('IP-200', 'Bridge Construction', 91, '2025-03-20'),
('IP-200', 'Rubble Clearing', 84, '2025-04-05'),
('IP-201', 'Speed Trial Alpha', 99, '2025-03-22'),
('QF-300', 'Data Crunch 9000', 67, '2025-04-01'),
('QF-300', 'Pattern Analysis', 73, '2025-04-10'),
('QF-301', 'Canyon Mapping', 82, '2025-03-28');
```

### Step 3: Aggregation queries

```sql
-- How many missions has each robot completed?
SELECT robot_code, COUNT(*) AS total_missions
FROM mission_log
GROUP BY robot_code;
```

| **robot_code** | **total_missions** |
|------------|----------------|
| RX-100     | 2              |
| RX-101     | 1              |
| IP-200     | 2              |
| IP-201     | 1              |
| QF-300     | 2              |
| QF-301     | 1              |

<br>

```sql
-- Average mission score per robot
SELECT robot_code, AVG(score) AS avg_score
FROM mission_log
GROUP BY robot_code;
```

```sql
-- Only robots with an average score above 85
SELECT robot_code, AVG(score) AS avg_score
FROM mission_log
GROUP BY robot_code
HAVING AVG(score) > 85;
```

| **robot_code** | **avg_score** |
|------------|-----------|
| RX-100     | 91.5      |
| IP-200     | 87.5      |
| IP-201     | 99.0      |

<br>

```sql
-- Total score and mission count for RX-100
SELECT robot_code, SUM(score) AS total_score, COUNT(*) AS missions, AVG(score) AS avg_score
FROM mission_log
WHERE robot_code = 'RX-100'
GROUP BY robot_code;
```

```sql
-- Highest mission score overall
SELECT robot_code, mission_name, MAX(score) AS best_score
FROM mission_log;
```

```sql
-- Lowest score for QF-300
SELECT robot_code, MIN(score) AS worst_score
FROM mission_log
WHERE robot_code = 'QF-300';
```

### Step 4: Logical operators in action

```sql
-- All missions from robots whose code starts with 'RX'
SELECT * FROM mission_log WHERE robot_code LIKE 'RX%';

-- Missions with scores between 80 and 95
SELECT * FROM mission_log WHERE score BETWEEN 80 AND 95;

-- Missions from March 2025 with score above 90
SELECT * FROM mission_log
WHERE mission_date BETWEEN '2025-03-01' AND '2025-03-31'
AND score > 90;
```

### Step 5: Sorting and filtering

```sql
-- All missions sorted by score (highest first)
SELECT * FROM mission_log ORDER BY score DESC;

-- Unique robot types
SELECT DISTINCT robot_type FROM robot;

-- Unique robot + type combinations
SELECT DISTINCT robot_name, robot_type FROM robot;
```

### Step 6: Joins

#### INNER JOIN — robots with their manufacturer info

```sql
SELECT r.serial_code, r.robot_name, r.robot_type, m.company_name, m.country
FROM robot r
INNER JOIN manufacturer m ON r.manufacturer_id = m.id;
```

| **serial_code** | **robot_name** | **robot_type** | **company_name** | **country** |
|-------------|-----------|------------|--------------|---------|
| RX-100      | Atlas     | Explorer   | NovaDyne     | Japan   |
| RX-101      | Nova      | Explorer   | NovaDyne     | Japan   |
| IP-200      | Titan     | Heavy Lifter | IronPulse  | Germany |
| IP-201      | Bolt      | Speed Runner | IronPulse  | Germany |
| QF-300      | Sage      | Analyst    | QuantumForge | USA     |
| QF-301      | Echo      | Explorer   | QuantumForge | USA     |

<br>

Only robots whose `manufacturer_id` matches a row in `manufacturer` are included.

#### LEFT JOIN — all manufacturers, even those with no robots

```sql
SELECT m.company_name, r.robot_name, r.robot_type
FROM manufacturer m
LEFT JOIN robot r ON m.id = r.manufacturer_id;
```

| **company_name** | **robot_name** | **robot_type** |
|--------------|-----------|------------|
| NovaDyne     | Atlas     | Explorer   |
| NovaDyne     | Nova      | Explorer   |
| IronPulse    | Titan     | Heavy Lifter |
| IronPulse    | Bolt      | Speed Runner |
| QuantumForge | Sage      | Analyst    |
| QuantumForge | Echo      | Explorer   |

<br>

In our current data every manufacturer has robots, so no NULLs appear. But if we added a manufacturer with no robots, they'd still show up here with NULL values in the robot columns.

#### RIGHT JOIN — all mission logs, even if a robot were missing

```sql
SELECT r.robot_name, ml.mission_name, ml.score
FROM robot r
RIGHT JOIN mission_log ml ON r.serial_code = ml.robot_code;
```

| **robot_name** | **mission_name** | **score** |
|-----------|--------------|-------|
| Atlas     | Volcano Recon | 95   |
| Atlas     | Deep Sea Dive | 88   |
| Nova      | Arctic Survey | 76   |
| Titan     | Bridge Construction | 91 |
| Titan     | Rubble Clearing | 84 |
| Bolt      | Speed Trial Alpha | 99 |
| Sage      | Data Crunch 9000 | 67 |
| Sage      | Pattern Analysis | 73 |
| Echo      | Canyon Mapping | 82  |

<br>

All mission logs are included — if a mission referenced a robot that didn't exist in the `robot` table, `robot_name` would be `NULL`.

#### Bonus: Three-table join

```sql
-- Full picture: manufacturer → robot → missions
SELECT m.company_name, r.robot_name, ml.mission_name, ml.score
FROM manufacturer m
INNER JOIN robot r ON m.id = r.manufacturer_id
INNER JOIN mission_log ml ON r.serial_code = ml.robot_code
ORDER BY m.company_name, ml.score DESC;
```

---

## 3. Guided Practice — Space Station Crew Database

Now it's your turn! Build a similar database but with a **space station** theme.

### Scenario

You manage a space station and need to track **agencies**, their **astronauts**, and **experiment logs**.

### Requirements

1. **Create three tables:**
   - `agency` — columns: `id` (PK, auto-increment), `agency_name`, `headquarters`
   - `astronaut` — columns: `badge_id` (PK, VARCHAR), `astronaut_name`, `agency_id` (FK → agency), `specialty`
   - `experiment_log` — columns: `id` (PK, auto-increment), `astronaut_badge` (FK → astronaut), `experiment_name`, `rating` (INT), `experiment_date` (DATE)

2. **Insert sample data:**
   - At least 3 agencies
   - At least 5 astronauts spread across the agencies
   - At least 8 experiment logs

3. **Write the following queries:**
   - Count how many experiments each astronaut has completed (`GROUP BY`)
   - Find the average rating per astronaut (`AVG` + `GROUP BY`)
   - Show only astronauts with an average rating above 80 (`HAVING`)
   - Find all experiments with a rating `BETWEEN` 70 and 90
   - List all astronauts whose name starts with a specific letter (`LIKE`)
   - Sort all experiment logs by rating in descending order (`ORDER BY DESC`)
   - Get unique specialties (`DISTINCT`)
   - Join `astronaut` with `agency` to show each astronaut's agency name (`INNER JOIN`)
   - Join all three tables to show agency → astronaut → experiment data
   - Use a `LEFT JOIN` from `agency` to `astronaut` to verify all agencies appear



---

## Remember

- **`GROUP BY`** splits data into groups; aggregate functions (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`) summarize each group.
- **`HAVING`** filters groups — use it instead of `WHERE` when your condition involves an aggregate.
- **`LIKE`** uses `%` (any characters) and `_` (one character) for pattern matching.
- **`BETWEEN`** is an inclusive range filter — great for dates and numeric ranges.
- **`ORDER BY`** sorts results; add `DESC` for descending order.
- **`DISTINCT`** removes duplicate rows from your result set.
- **`INNER JOIN`** returns only matching rows; **`LEFT JOIN`** keeps all rows from the left table.
- You can chain multiple joins to connect three or more tables.

## Additional Resources

- [SQL Aggregation Functions (W3Schools)](https://www.w3schools.com/sql/sql_count_avg_sum.asp)
- [SQL GROUP BY & HAVING (Mode Analytics)](https://mode.com/sql-tutorial/sql-group-by/)
- [Visual Explanation of SQL Joins (Coding Horror)](https://blog.codinghorror.com/a-visual-explanation-of-sql-joins/)
- [SQL LIKE Operator (W3Schools)](https://www.w3schools.com/sql/sql_like.asp)
