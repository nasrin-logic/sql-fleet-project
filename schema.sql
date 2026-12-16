-- Truck Fleet Database (SQLite)
-- Run this file first.

DROP TABLE IF EXISTS trips;
DROP TABLE IF EXISTS trucks;
DROP TABLE IF EXISTS drivers;

CREATE TABLE drivers (
    driver_id  INTEGER PRIMARY KEY,
    name       TEXT NOT NULL,
    home_city  TEXT NOT NULL,
    hire_date  DATE NOT NULL
);

CREATE TABLE trucks (
    truck_id   INTEGER PRIMARY KEY,
    plate      TEXT NOT NULL UNIQUE,
    model      TEXT NOT NULL,
    year       INTEGER NOT NULL
);

CREATE TABLE trips (
    trip_id      INTEGER PRIMARY KEY,
    driver_id    INTEGER NOT NULL REFERENCES drivers(driver_id),
    truck_id     INTEGER NOT NULL REFERENCES trucks(truck_id),
    start_city   TEXT NOT NULL,
    end_city     TEXT NOT NULL,
    trip_date    DATE NOT NULL,
    distance_km  INTEGER NOT NULL CHECK (distance_km > 0),
    fuel_liters  REAL NOT NULL,
    fuel_cost    REAL NOT NULL,   -- in EUR
    revenue      REAL NOT NULL    -- in EUR
);
