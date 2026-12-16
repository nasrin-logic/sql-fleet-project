-- Sample data (made up). Run this after schema.sql.

INSERT INTO drivers (driver_id, name, home_city, hire_date) VALUES
(1, 'Moaaz',  'Augsburg',  '2021-03-01'),
(2, 'Stefan', 'München',   '2019-07-15'),
(3, 'Jonas',  'Stuttgart', '2022-01-10'),
(4, 'Karim',  'Nürnberg',  '2020-09-05'),
(5, 'Lukas',  'Hamburg',   '2023-02-20'),
(6, 'Dimitri','Berlin',    '2018-11-12'),
(7, 'Tarek',  'Frankfurt', '2026-01-02');

INSERT INTO trucks (truck_id, plate, model, year) VALUES
(1, 'A-MZ 101', 'Mercedes Actros', 2021),
(2, 'M-ST 202', 'MAN TGX',         2020),
(3, 'S-JN 303', 'Scania R450',     2022),
(4, 'N-KR 404', 'Volvo FH',        2019);

INSERT INTO trips (trip_id, driver_id, truck_id, start_city, end_city, trip_date, distance_km, fuel_liters, fuel_cost, revenue) VALUES
(1,  1, 1, 'Augsburg',  'München',   '2026-01-05',  75,  24.0,   38.40,  320.00),
(2,  1, 1, 'München',   'Berlin',    '2026-01-07', 585, 190.0, 304.00, 1850.00),
(3,  1, 1, 'Berlin',    'Hamburg',   '2026-01-09', 290,  96.0, 153.60,  980.00),
(4,  2, 2, 'München',   'Stuttgart', '2026-01-06', 235,  78.0, 124.80,  760.00),
(5,  2, 2, 'Stuttgart', 'Köln',      '2026-01-08', 370, 122.0, 195.20, 1240.00),
(6,  2, 2, 'Köln',      'München',   '2026-01-10', 575, 188.0, 300.80, 1790.00),
(7,  3, 3, 'Stuttgart', 'Nürnberg',  '2026-01-05', 210,  70.0, 112.00,  690.00),
(8,  3, 3, 'Nürnberg',  'Berlin',    '2026-01-08', 440, 145.0, 232.00, 1420.00),
(9,  3, 3, 'Berlin',    'Stuttgart', '2026-01-11', 630, 205.0, 328.00, 1980.00),
(10, 4, 4, 'Nürnberg',  'Frankfurt', '2026-01-06', 225,  76.0, 121.60,  740.00),
(11, 4, 4, 'Frankfurt', 'Hamburg',   '2026-01-09', 490, 165.0, 264.00, 1540.00),
(12, 4, 4, 'Hamburg',   'Nürnberg',  '2026-01-12', 610, 200.0, 320.00, 1900.00),
(13, 5, 1, 'Hamburg',   'Bremen',    '2026-01-13', 120,  40.0,  64.00,  410.00),
(14, 5, 1, 'Bremen',    'Köln',      '2026-01-14', 315, 105.0, 168.00,  990.00),
(15, 6, 2, 'Berlin',    'Dresden',   '2026-01-13', 195,  66.0, 105.60,  640.00),
(16, 6, 2, 'Dresden',   'München',   '2026-01-15', 460, 152.0, 243.20,  1450.00),
(17, 1, 3, 'Augsburg',  'Stuttgart', '2026-01-16', 160,  54.0,  86.40,  520.00),
(18, 2, 4, 'München',   'Frankfurt', '2026-01-17', 395, 130.0, 208.00,  1260.00),
(19, 5, 3, 'Hamburg',   'Berlin',    '2026-01-18', 290,  97.0, 155.20,  960.00),
(20, 6, 1, 'Berlin',    'Nürnberg',  '2026-01-19', 440, 146.0, 233.60,  1400.00);
