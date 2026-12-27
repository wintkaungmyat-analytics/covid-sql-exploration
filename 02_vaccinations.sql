-- CTE: doses compared with population
WITH popvsvac AS (
    SELECT dea.continent, dea.location, dea.date,
           dea.population, vac.new_vaccinations,
           SUM(vac.new_vaccinations) OVER (
               PARTITION BY dea.location
               ORDER BY dea.date
           ) AS rolling_people_vaccinated
    FROM coviddeaths AS dea
    JOIN covidvaccinations AS vac
      ON dea.location = vac.location
     AND dea.date = vac.date
    WHERE dea.continent <> ''
)
SELECT *,
       Round((rolling_people_vaccinated / population) * 100, 2) AS percent_vaccinated
FROM popvsvac
ORDER BY location, date;

--  Temp table
DROP TABLE IF EXISTS percent_population_vaccinated;
CREATE TEMP TABLE percent_population_vaccinated AS
SELECT dea.continent, dea.location, dea.date,
       dea.population, vac.new_vaccinations,
       SUM(vac.new_vaccinations) OVER (
           PARTITION BY dea.location
           ORDER BY dea.date
       ) AS rolling_people_vaccinated
FROM coviddeaths AS dea
JOIN covidvaccinations AS vac
  ON dea.location = vac.location
 AND dea.date = vac.date
WHERE dea.continent <> '';

SELECT *,
       ROUND((rolling_people_vaccinated / population) * 100, 2) AS percent_vaccinated
FROM percent_population_vaccinated
ORDER BY location, date;

-- View for visualization
CREATE OR REPLACE VIEW percent_population_vaccinated_view AS
SELECT dea.continent, dea.location, dea.date,
       dea.population, vac.new_vaccinations,
       SUM(vac.new_vaccinations) OVER (
           PARTITION BY dea.location
           ORDER BY dea.date
       ) AS rolling_people_vaccinated
FROM coviddeaths AS dea
JOIN covidvaccinations AS vac
  ON dea.location = vac.location
 AND dea.date = vac.date
WHERE dea.continent <> '';

SELECT * FROM percent_population_vaccinated_view LIMIT 100;
