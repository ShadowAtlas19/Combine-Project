# Data sources and dictionary

Ministry of Road Transport and Highways (MoRTH), Government of India. [Road Accidents in India 2023](https://morth.gov.in/backend/documents/uploaded/Road-Accident-in-India-2023-Publications.pdf).

| CSV | Grain and coverage | Source table |
|---|---|---|
| national.csv | One India-wide row per year, 2019–2023 | 1.1 |
| regions.csv | One state or union territory per year, 2021–2023. All 36 regions in each year. | 5.1 and 5.6 |
| violations.csv | One India-wide reported violation category per year, 2022–2023 | 3.1 |
| roads.csv | One India-wide road category in 2023 | 1.3 |

`year` is the calendar year. `accidents` counts reported crashes. `fatalities` and `injuries` count people. `kind` indicates a state or union territory. `category` identifies a road class or the reported traffic rule violation class.

We converted Indian comma grouping to integers, standardized a few regional/category names, and kept the merged Dadra and Nagar Haveli and Daman and Diu entry. We used the 2021–2023 period for a consistent 36-region comparison with separate Ladakh figures. We omitted the obsolete standalone Daman and Diu row, published as blank or zero in this period. Regional crash and fatality totals reconcile to Table 1.1 in each included year.

Table 1.3 gives 105,662 accidents on State Highways in 2023. We used that table value because the three road categories sum to the published total of 480,583. The executive summary prints 105,622 for this category.

The 2023 violation categories sum to 480,583 crashes, 172,890 fatalities and 462,825 injuries. In 2022, Table 3.1 category accident counts sum to 461,312 and injury counts sum to 443,366. Fatality category counts sum to 168,491. Shares use the published national totals as denominators.

The source uses police-reported aggregate counts. Comparisons can reflect differences in reporting practices. Severity is fatalities per 100 reported crashes and can exceed 100 if multiple people die in a crash. Estimating individual travel risk requires exposure data such as vehicle-kilometres. Locating hazardous road segments requires crash coordinates or segment identifiers. Reported violations are recorded associations. They do not isolate all contributing factors.
