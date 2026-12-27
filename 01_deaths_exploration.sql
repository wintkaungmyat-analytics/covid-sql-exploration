-- 1. Total cases vs total deaths
SELECT
    location,
    date,
    total_cases,
    total_deaths,
    100.0 * total_deaths::numeric
        / NULLIF(total_cases::numeric, 0) AS death_percentage
FROM "CovidDeaths"
WHERE NULLIF(continent, '') IS NOT NULL
ORDER BY location, date;

-- 2. Total cases vs population
SELECT
    location,
    date,
    population,
    total_cases,
    100.0 * total_cases::numeric
        / NULLIF(population, 0) AS infected_percentage
FROM "CovidDeaths"
WHERE NULLIF(continent, '') IS NOT NULL
ORDER BY location, date;

-- 3. Countries with the highest infection rate
SELECT
    location,
    population,
    MAX(total_cases) AS highest_case_count,
    100.0 * MAX(total_cases)::numeric
        / NULLIF(population, 0) AS infected_percentage
FROM "CovidDeaths"
WHERE NULLIF(continent, '') IS NOT NULL
GROUP BY location, population
ORDER BY infected_percentage DESC NULLS LAST;

-- 4a. Countries with the most deaths
SELECT
    location,
    MAX(total_deaths) AS total_death_count
FROM "CovidDeaths"
WHERE NULLIF(continent, '') IS NOT NULL
GROUP BY location
ORDER BY total_death_count DESC NULLS LAST;

-- 4b. Continents with the most deaths
SELECT
    location AS continent_name,
    MAX(total_deaths) AS total_death_count
FROM "CovidDeaths"
WHERE NULLIF(continent, '') IS NULL
  AND location NOT IN ('World', 'European Union', 'International')
GROUP BY location
ORDER BY total_death_count DESC NULLS LAST;

-- 5a. Global numbers
SELECT
    SUM(new_cases) AS total_cases,
    SUM(new_deaths) AS total_deaths,
    100.0 * SUM(new_deaths)::numeric
        / NULLIF(SUM(new_cases)::numeric, 0) AS death_percentage
FROM "CovidDeaths"
WHERE NULLIF(continent, '') IS NOT NULL;

-- 5b. Global numbers by date
SELECT
    date,
    SUM(new_cases) AS total_cases,
    SUM(new_deaths) AS total_deaths,
    100.0 * SUM(new_deaths)::numeric
        / NULLIF(SUM(new_cases)::numeric, 0) AS death_percentage
FROM "CovidDeaths"
WHERE NULLIF(continent, '') IS NOT NULL
GROUP BY date
ORDER BY date;