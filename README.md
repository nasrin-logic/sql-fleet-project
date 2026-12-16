# Truck Fleet SQL Project 🚚

A small SQL project about a German truck fleet. It tracks drivers, trucks
and trips, and answers business questions such as: who drove the most
kilometers, which truck earns the most profit, and how much fuel each
driver uses.

The data is made up and only for learning.

## What I practiced

- Creating tables with primary keys, foreign keys and `CHECK` rules
- `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`
- `JOIN` and `LEFT JOIN` across 2 and 3 tables
- `GROUP BY`, `HAVING` and aggregate functions (`SUM`, `COUNT`)
- A window function (running total)

## Database structure

| Table | Columns |
|-------|---------|
| `drivers` | driver_id, name, home_city, hire_date |
| `trucks`  | truck_id, plate, model, year |
| `trips`   | trip_id, driver_id, truck_id, start_city, end_city, trip_date, distance_km, fuel_liters, fuel_cost, revenue |

One driver and one truck can have many trips (one-to-many).

## Files

| File | Purpose |
|------|---------|
| `schema.sql` | Creates the three tables |
| `insert_data.sql` | Adds the sample data |
| `queries.sql` | 10 questions answered in SQL |

## How to run it

1. Install [DB Browser for SQLite](https://sqlitebrowser.org/) (free), or use the `sqlite3` command line.
2. Create a new empty database.
3. Run `schema.sql`, then `insert_data.sql`, then try the queries in `queries.sql`.

With the command line:

```bash
sqlite3 fleet.db < schema.sql
sqlite3 fleet.db < insert_data.sql
sqlite3 fleet.db < queries.sql
```

## Example: kilometers per driver

```sql
SELECT d.name, COUNT(t.trip_id) AS trips, SUM(t.distance_km) AS total_km
FROM drivers d
JOIN trips t ON t.driver_id = d.driver_id
GROUP BY d.driver_id
ORDER BY total_km DESC;
```

| name | trips | total_km |
|------|-------|----------|
| Stefan | 4 | 1575 |
| Karim | 3 | 1325 |
| Jonas | 3 | 1280 |
| Moaaz | 4 | 1110 |
| Dimitri | 3 | 1095 |
| Lukas | 3 | 725 |

## Example: profit per truck

| plate | model | total_profit (EUR) |
|-------|-------|--------------------|
| A-MZ 101 | Mercedes Actros | 4988.40 |
| M-ST 202 | MAN TGX | 4910.40 |
| S-JN 303 | Scania R450 | 4656.40 |
| N-KR 404 | Volvo FH | 4526.40 |

## Ideas to extend it

- Add a `maintenance` table with repair costs per truck
- Calculate profit per kilometer
- Find the busiest week
- Add an index and compare query speed
