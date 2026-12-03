CREATE TABLE reporting_year (
  year INTEGER PRIMARY KEY CHECK (year >= 1900)
);

CREATE TABLE region (
  region_id INTEGER PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  kind VARCHAR(20) NOT NULL CHECK (kind IN ('State', 'Union territory'))
);

CREATE TABLE violation (
  violation_id INTEGER PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE road_type (
  road_type_id INTEGER PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE national_summary (
  year INTEGER PRIMARY KEY,
  accidents INTEGER NOT NULL CHECK (accidents >= 0),
  fatalities INTEGER NOT NULL CHECK (fatalities >= 0),
  injuries INTEGER NOT NULL CHECK (injuries >= 0),
  FOREIGN KEY (year) REFERENCES reporting_year(year)
);

CREATE TABLE regional_summary (
  region_id INTEGER NOT NULL,
  year INTEGER NOT NULL,
  accidents INTEGER NOT NULL CHECK (accidents >= 0),
  fatalities INTEGER NOT NULL CHECK (fatalities >= 0),
  PRIMARY KEY (region_id, year),
  FOREIGN KEY (region_id) REFERENCES region(region_id),
  FOREIGN KEY (year) REFERENCES reporting_year(year)
);

CREATE TABLE violation_summary (
  violation_id INTEGER NOT NULL,
  year INTEGER NOT NULL,
  accidents INTEGER NOT NULL CHECK (accidents >= 0),
  fatalities INTEGER NOT NULL CHECK (fatalities >= 0),
  injuries INTEGER NOT NULL CHECK (injuries >= 0),
  PRIMARY KEY (violation_id, year),
  FOREIGN KEY (violation_id) REFERENCES violation(violation_id),
  FOREIGN KEY (year) REFERENCES reporting_year(year)
);

CREATE TABLE road_summary (
  road_type_id INTEGER NOT NULL,
  year INTEGER NOT NULL,
  accidents INTEGER NOT NULL CHECK (accidents >= 0),
  fatalities INTEGER NOT NULL CHECK (fatalities >= 0),
  injuries INTEGER NOT NULL CHECK (injuries >= 0),
  PRIMARY KEY (road_type_id, year),
  FOREIGN KEY (road_type_id) REFERENCES road_type(road_type_id),
  FOREIGN KEY (year) REFERENCES reporting_year(year)
);

CREATE INDEX ix_regional_year ON regional_summary(year);
