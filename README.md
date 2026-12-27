# COVID-19 Data Exploration with SQL

A SQL project using COVID-19 data up to 30 April 2021, based on Alex the Analyst's [tutorial](https://youtu.be/qfyynHBFOsM) and adapted for PostgreSQL.

**Tools:** PostgreSQL, DBeaver

## Files

- `01_deaths_exploration.sql`: cases, deaths, infection rates and global numbers
- `02_vaccinations.sql`: vaccination analysis, joining the deaths and vaccination data

## SQL skills used

- Filtering, sorting and aggregate functions (`SUM`, `MAX`, `GROUP BY`)
- Data type conversion and handling empty values (`NULLIF`)
- Joins and window functions (rolling totals)
- CTEs, temporary tables and views

## Findings from the deaths data

- About 0.09% of Thailand's population had a reported case.
- Andorra had the highest infection rate, at about 17%.
- Europe had the most deaths of any continent.
- Globally, about 2.11% of reported cases ended in death.

## How to run

1. Create a PostgreSQL database named `PortfolioProject`.
2. Import the data as two tables, `CovidDeaths` and `CovidVaccinations`, with `date` as a date type and number columns used in calculations as number types.
3. Run `01_deaths_exploration.sql`, then `02_vaccinations.sql`.

## Team

- [kyaw-myat-htut](https://github.com/kyaw-myat-htut): deaths exploration (01)
- [wintkaungmyat-analytics](https://github.com/wintkaungmyat-analytics): vaccination analysis (02)
