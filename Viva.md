# RoadSense viva notes

**Shahnawaz Shaikh · SCFU125088**

1. **What problem does RoadSense solve?** It helps compare reported accident counts and severity across years, regions and road categories.
2. **What is the source?** MoRTH's *Road Accidents in India 2023*. The national totals cover 2019–2023, regions cover 2021–2023, and reported violations cover 2022–2023.
3. **How are counts and severity different?** A count measures how many crashes occurred. Severity is fatalities divided by accidents, multiplied by 100. One accident can kill multiple people.
4. **What did the analysis show?** In 2023, Tamil Nadu had the most reported crashes and Uttar Pradesh had the most fatalities. Bihar led the severity ranking among regions with at least 1,000 crashes.
5. **Why use a minimum crash count in the severity view?** A small number of crashes can cause a volatile ratio. The project uses a 1,000-crash threshold and displays it in the dashboard.
6. **What was the leading violation category?** Over-speeding accounted for 68.4% of India's reported crashes in 2023. This is an accident classification recorded in the source.
7. **What is the regional table's primary key?** The pair `(region_id, year)`. A region can appear in several years and a year contains many regions.
8. **How do you check extraction accuracy?** Query 6 sums regional accidents and fatalities and compares them with the published national totals. The difference is zero for each included year.
9. **How does the site work offline?** JavaScript loads a bundled data file and recomputes rankings in the browser. A Python script builds that file and the SQLite database from the same CSV files.
10. **What data would help locate hazardous stretches of road?** Coordinates or segment identifiers, ideally with traffic volume or distance travelled to give an exposure measure.
