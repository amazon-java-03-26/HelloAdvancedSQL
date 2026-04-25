# Exercises — SQL Aggregation and Intermediate Queries

These exercises reinforce the concepts from today's lesson: aggregation functions, `GROUP BY`, `HAVING`, logical operators, sorting, filtering, and joins. Each exercise uses a different theme — **you must create the schema, seed the data, and write the queries yourself**.

---

## Exercise 1: Pet Shelter

A local pet shelter tracks its animals and adoption records.

### Schema

- `shelter` — `id` (PK, auto-increment), `shelter_name`, `city`
- `animal` — `id` (PK, auto-increment), `animal_name`, `species`, `shelter_id` (FK → shelter), `age` (INT)
- `adoption` — `id` (PK, auto-increment), `animal_id` (FK → animal), `adopter_name`, `adoption_date` (DATE), `fee` (DECIMAL)

### Tasks

1. Create the three tables with proper primary and foreign keys.
2. Insert at least **3 shelters**, **6 animals**, and **7 adoption records**.
3. Write queries to:
   - Count how many animals each shelter currently has.
   - Find the average adoption fee per shelter.
   - Show only shelters where the average fee is above 50 (`HAVING`).
   - List all animals whose name starts with `'B'` (`LIKE`).
   - Find all adoptions with a fee `BETWEEN` 30 and 80.
   - Sort adoptions by fee in descending order.

---

## Exercise 2: Coffee Shop Orders

A chain of coffee shops wants to analyze its sales.

### Schema

- `shop` — `id` (PK, auto-increment), `shop_name`, `neighborhood`
- `drink` — `id` (PK, auto-increment), `drink_name`, `category` (e.g., 'Hot', 'Cold', 'Blended'), `price` (DECIMAL)
- `order_log` — `id` (PK, auto-increment), `shop_id` (FK → shop), `drink_id` (FK → drink), `quantity` (INT), `order_date` (DATE)

### Tasks

1. Create the three tables.
2. Insert at least **3 shops**, **5 drinks**, and **8 orders**.
3. Write queries to:
   - Total quantity of drinks sold per shop (`SUM` + `GROUP BY`).
   - Average quantity per order for each drink (`AVG` + `GROUP BY`).
   - Only drinks with a total quantity sold above 5 (`HAVING`).
   - All orders placed in a specific month using `BETWEEN` on the date.
   - Unique drink categories (`DISTINCT`).
   - Join `order_log` with `shop` and `drink` to show shop name, drink name, quantity, and order date.
   - Use a `LEFT JOIN` from `drink` to `order_log` to find any drinks that have never been ordered.

---

## Exercise 3: Gym Membership

A gym chain tracks its locations, members, and workout sessions.

### Schema

- `gym` — `id` (PK, auto-increment), `gym_name`, `city`
- `member` — `id` (PK, auto-increment), `member_name`, `gym_id` (FK → gym), `membership_type` (e.g., 'Basic', 'Premium')
- `workout` — `id` (PK, auto-increment), `member_id` (FK → member), `workout_type` (e.g., 'Cardio', 'Weights'), `duration_minutes` (INT), `workout_date` (DATE)

### Tasks

1. Create the three tables.
2. Insert at least **3 gyms**, **6 members**, and **9 workout records**.
3. Write queries to:
   - Count the number of workouts per member.
   - Find the average workout duration per gym.
   - Show only gyms where the average workout duration exceeds 45 minutes (`HAVING`).
   - Find all workouts with duration `BETWEEN` 30 and 60 minutes.
   - List all members whose name contains `'an'` (`LIKE` with `%`).
   - Get unique workout types (`DISTINCT`).
   - Sort workouts by duration descending.
   - `INNER JOIN` member with gym to show member name and gym name.
   - Three-table join: gym → member → workout, ordered by gym name.

---

## Exercise 4: Music Streaming

A music streaming service tracks artists, songs, and play history.

### Schema

- `artist` — `id` (PK, auto-increment), `artist_name`, `genre`
- `song` — `id` (PK, auto-increment), `title`, `artist_id` (FK → artist), `duration_seconds` (INT)
- `play_log` — `id` (PK, auto-increment), `song_id` (FK → song), `listener_name`, `play_date` (DATE)

### Tasks

1. Create the three tables.
2. Insert at least **3 artists**, **6 songs**, and **10 play records**.
3. Write queries to:
   - Count total plays per song (`GROUP BY`).
   - Find the most-played song (`ORDER BY` + `LIMIT`).
   - Average song duration per artist.
   - Only artists whose average song duration is above 200 seconds (`HAVING`).
   - Find all songs whose title starts with `'The'` (`LIKE`).
   - All plays from a specific date range (`BETWEEN`).
   - Unique genres (`DISTINCT`).
   - Join `song` with `artist` to show song title alongside artist name and genre.
   - `LEFT JOIN` from `song` to `play_log` to find songs that have never been played.
   - Three-table join: artist → song → play_log, sorted by play count descending.
