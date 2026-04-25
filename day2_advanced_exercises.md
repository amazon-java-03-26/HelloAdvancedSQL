# Advanced Exercises — SQL Aggregation and Intermediate Queries

These exercises are **optional** and designed for students who want an extra challenge. They combine multiple concepts from today's lesson and require more complex thinking.

---

## Exercise 1: E-Sports Tournament Analytics

An e-sports organization runs tournaments across multiple games and wants deep analytics on player performance.

### Schema

- `game` — `id` (PK, auto-increment), `game_title`, `genre`, `max_players` (INT)
- `team` — `id` (PK, auto-increment), `team_name`, `region`, `game_id` (FK → game)
- `player` — `id` (PK, auto-increment), `player_tag`, `real_name`, `team_id` (FK → team), `role` (e.g., 'DPS', 'Support', 'Tank')
- `match_result` — `id` (PK, auto-increment), `player_id` (FK → player), `match_date` (DATE), `kills` (INT), `deaths` (INT), `assists` (INT), `score` (INT)

### Tasks

1. Create all four tables with proper keys and relationships.
2. Insert at least **2 games**, **4 teams** (2 per game), **8 players**, and **12 match results**.
3. Write the following queries:
   - Average score per team (join `player` → `team`, then aggregate).
   - Total kills, deaths, and assists per player — sorted by kills descending.
   - The player with the **best kill/death ratio** (`SUM(kills) / SUM(deaths)`).
   - Teams where the average player score is above 75 (`HAVING`).
   - All matches from a specific date range where score was above 80 (`BETWEEN` + `AND`).
   - Players whose tag contains `'x'` (case-insensitive pattern matching with `LIKE`).
   - Unique roles across all players (`DISTINCT`).
   - A four-table join: game → team → player → match_result, showing game title, team name, player tag, and score — ordered by game title then score descending.
   - Use a `LEFT JOIN` to find any teams that have **no match results** at all (through their players).

### Stretch Goal

- Write a query that ranks players within each team by their average score. (Hint: use a subquery or `ORDER BY` within grouped results.)

---

## Exercise 2: Hospital Patient Tracking

A hospital network needs to analyze patient visits, doctor performance, and department statistics.

### Schema

- `department` — `id` (PK, auto-increment), `dept_name`, `floor` (INT)
- `doctor` — `id` (PK, auto-increment), `doctor_name`, `specialty`, `department_id` (FK → department)
- `patient` — `id` (PK, auto-increment), `patient_name`, `date_of_birth` (DATE), `city`
- `visit` — `id` (PK, auto-increment), `patient_id` (FK → patient), `doctor_id` (FK → doctor), `visit_date` (DATE), `diagnosis`, `cost` (DECIMAL)

### Tasks

1. Create all four tables.
2. Insert at least **3 departments**, **5 doctors**, **6 patients**, and **10 visits**.
3. Write the following queries:
   - Total number of visits per doctor.
   - Average visit cost per department (requires joining `visit` → `doctor` → `department`).
   - Departments where total visit revenue exceeds 1000 (`SUM` + `HAVING`).
   - The doctor with the highest number of visits (`COUNT` + `ORDER BY` + `LIMIT`).
   - All visits in a date range with cost above a threshold (`BETWEEN` + `AND`).
   - Patients whose city starts with `'S'` (`LIKE`).
   - Unique diagnoses across all visits (`DISTINCT`).
   - A full chain join: department → doctor → visit → patient, showing department name, doctor name, patient name, diagnosis, and cost.
   - `LEFT JOIN` from `doctor` to `visit` to find doctors who have had **zero** visits.
   - `LEFT JOIN` from `patient` to `visit` to find patients who have **never** visited.

### Stretch Goals

- Find the **most common diagnosis** (hint: `GROUP BY diagnosis` + `ORDER BY COUNT(*) DESC` + `LIMIT 1`).
- Calculate the average cost per visit for each doctor's specialty, and only show specialties where the average cost exceeds 150.

---

## Exercise 3: Supply Chain Logistics

A logistics company tracks warehouses, products, and shipments across multiple regions.

### Schema

- `warehouse` — `id` (PK, auto-increment), `warehouse_name`, `region`, `capacity` (INT)
- `product` — `id` (PK, auto-increment), `product_name`, `category`, `weight_kg` (DECIMAL), `warehouse_id` (FK → warehouse)
- `shipment` — `id` (PK, auto-increment), `product_id` (FK → product), `destination`, `quantity` (INT), `ship_date` (DATE), `status` (VARCHAR — e.g., 'Delivered', 'In Transit', 'Pending')

### Tasks

1. Create all three tables.
2. Insert at least **3 warehouses**, **6 products**, and **10 shipments** with varied statuses.
3. Write the following queries:
   - Total quantity shipped per product (`SUM` + `GROUP BY`).
   - Average shipment quantity per warehouse (join `shipment` → `product` → `warehouse`).
   - Warehouses where total shipped quantity exceeds 50 (`HAVING`).
   - Count of shipments by status (`GROUP BY status`).
   - All shipments that are `'In Transit'` and shipped after a certain date (`AND`).
   - Products whose name contains `'Pro'` (`LIKE`).
   - All shipments in a specific month (`BETWEEN` on dates).
   - Unique destinations (`DISTINCT`).
   - Sort shipments by quantity descending, then by ship date ascending.
   - Three-table join: warehouse → product → shipment, showing all details.
   - `LEFT JOIN` from `product` to `shipment` to find products that have **never been shipped**.

### Stretch Goals

- Find the warehouse with the **highest total weight shipped** (join product weight × shipment quantity).
- Write a query that shows, for each region, the number of warehouses, total products stored, and total shipments sent.
