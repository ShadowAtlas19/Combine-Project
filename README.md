# RoadSense — Road Accident Analysis System

**Shahnawaz Shaikh · SCFU125088**  
B.Tech CSE · Semester 3 · MIT Vishwaprayag University

RoadSense explores police-reported road accident patterns in India. Extract the ZIP and open **index.html** in a browser. The site runs offline and updates charts and rankings when you change a filter.

| Subject | Open these files |
|---|---|
| FSD | `index.html`, `analysis.html`, `database.html`, `css/`, `js/` and the desktop/mobile screenshots in `submission/` |
| EDA | `eda/RoadSense.ipynb` (executed), `submission/RoadSense_Report.pdf` and `submission/RoadSense_Presentation.pptx` |
| DBMS | `assets/er.png`, `db/Normalization.md`, `db/schema.sql`, `db/data.sql`, `db/queries.sql` and `db/roadsense.sqlite` |
| Viva | `submission/Viva.md` |

## FSD demonstration

1. Open **Overview** and select 2020 using the year dropdown or a chart bar. The indicators update.
2. Open **Explore**. Switch from accidents to fatalities and then to deaths per 100 crashes. Filter by state or union territory and download the filtered results as CSV.
3. Compare India-wide reported violation shares in 2022 and 2023. Open **Database** to show the ER diagram and query results.

The frontend uses HTML, CSS and JavaScript. `js/data.js` is the generated data snapshot used in the offline browser. The database page shows saved query output from the same SQLite database.

## DBMS demonstration

Open `db/roadsense.sqlite` in DB Browser for SQLite or run the queries from the project folder:

```sh
sqlite3 -header -column db/roadsense.sqlite < db/queries.sql
```

To recreate the SQLite database, SQL inserts and browser snapshot from the CSVs:

```sh
python3 db/build.py
```

For MySQL 8.0.16+, create and select a fresh database, then run these commands in the client started from the project folder:

```sql
CREATE DATABASE roadsense;
USE roadsense;
SOURCE db/schema.sql
SOURCE db/data.sql
SOURCE db/queries.sql
```

## Rerun the EDA

From the project folder:

```sh
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r eda/requirements.txt
jupyter lab eda/RoadSense.ipynb
```

See [data/SOURCES.md](data/SOURCES.md) for the data dictionary, reporting years and source table numbers.
