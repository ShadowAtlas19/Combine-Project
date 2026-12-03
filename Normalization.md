# RoadSense database design

**Shahnawaz Shaikh · SCFU125088**

## Grain and relationships

`reporting_year` has one row per calendar year. Each year may appear zero or one time in the national summary and any number of times in the regional, violation and road summaries.

`region`, `violation` and `road_type` each hold a list of named entities. Each dimension row may link to many annual summary records. Each regional, violation or road summary belongs to exactly one entity of its corresponding dimension and one reporting year.

## Functional dependencies and candidate keys

| Relation | Candidate keys | Non-trivial dependencies |
|---|---|---|
| reporting_year | year | No non-key attributes |
| region | region_id or name | region_id → name, kind. name → region_id, kind. |
| violation | violation_id or name | violation_id → name. name → violation_id. |
| road_type | road_type_id or name | road_type_id → name. name → road_type_id. |
| national_summary | year | year → accidents, fatalities, injuries. |
| regional_summary | (region_id, year) | (region_id, year) → accidents, fatalities. |
| violation_summary | (violation_id, year) | (violation_id, year) → accidents, fatalities, injuries. |
| road_summary | (road_type_id, year) | (road_type_id, year) → accidents, fatalities, injuries. |

Region names, violation names and road type names have NOT NULL and UNIQUE constraints. The listed functional dependencies follow from the intended meaning of the data and these constraints.

## From source tables to BCNF

1. **1NF:** Original tables have one column per year. Unpivot into rows with one calendar year per row. Keep names and counts as atomic values. For each source grouping, identify records by geography or category and year.
2. **2NF:** An example flat regional relation would hold `(region_id, year, region_name, kind, accidents, fatalities)`. The region name and kind depend on `region_id` alone. Move these attributes to `region`. Use the same decomposition for violation and road type names, whose values also depend on a single ID.
3. **3NF:** Store dimension descriptions only in their dimension relations. Store the year's counts alongside their keys. Calculate severity, share and year-over-year change when needed.
4. **BCNF:** Each determinant in the listed non-trivial dependencies is a candidate key. The decomposed relations meet BCNF under these stated dependencies.

**Lossless join:** In each dimension-to-summary split, the shared ID determines the entire dimension row. The FK ensures a matching row exists, and the dimension key ensures one match. Joining by both entity ID and year aligns summary data to the relevant source grain.

**Dependency preservation:** The ID-to-label dependencies remain enforceable within dimension tables. Count dependencies remain enforceable through the primary keys of the summary tables. FKs preserve the reporting year and entity references. National, regional, violation and road summaries describe different breakdowns of the same crash population. Sum counts within a single breakdown.
