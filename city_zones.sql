-- city_zones.sql  |  Ride Demand Forecasting Data Prep Engine
-- Contains intentional NULLs and duplicate rows for preprocessing practice

DROP TABLE IF EXISTS city_zones;
CREATE TABLE city_zones (
    zone_name          TEXT,
    population_density INTEGER,
    traffic_index      REAL,
    avg_speed_kmph     REAL,
    zone_type          TEXT,
    traffic_level      TEXT
);

INSERT INTO city_zones VALUES ('Zone_1', 4921, 2.43, 30.9, 'Residential', 'High');
INSERT INTO city_zones VALUES ('Zone_2', 6371, 0.91, NULL, 'Residential', 'Low');
INSERT INTO city_zones VALUES ('Zone_3', 12971, 2.11, 38.0, 'Business', NULL);
INSERT INTO city_zones VALUES ('Zone_4', 4038, 2.46, 48.2, 'Business', 'High');
INSERT INTO city_zones VALUES ('Zone_5', 2590, 1.31, 43.9, 'Business', 'Medium');
INSERT INTO city_zones VALUES ('Zone_6', 14627, 0.54, 37.6, 'Mixed', 'Low');
INSERT INTO city_zones VALUES ('Zone_7', 11070, 0.64, 45.2, 'Industrial', NULL);
INSERT INTO city_zones VALUES ('Zone_8', 4516, 1.93, 31.0, 'Business', 'Medium');
INSERT INTO city_zones VALUES ('Zone_9', 11037, 1.83, 56.1, 'Mixed', 'Medium');
INSERT INTO city_zones VALUES ('Zone_10', 2440, NULL, NULL, 'Industrial', NULL);
INSERT INTO city_zones VALUES ('Zone_4', 4038, 2.46, 48.2, 'Business', NULL);
INSERT INTO city_zones VALUES ('Zone_9', 11037, 1.83, NULL, 'Mixed', 'Medium');
INSERT INTO city_zones VALUES ('Zone_8', 4516, 1.93, 31.0, 'Business', 'Medium');