-- Query Titanic data directly from S3 via Athena
SELECT * FROM titanic_db.pranav_de_titanic_pipeline LIMIT 10;

-- Survival rate by passenger class
SELECT 
    pclass,
    COUNT(*) as total_passengers,
    SUM(CAST(survived AS INTEGER)) as survivors,
    ROUND(AVG(CAST(survived AS DOUBLE)) * 100, 1) as survival_rate
FROM titanic_db.pranav_de_titanic_pipeline
GROUP BY pclass
ORDER BY pclass;
