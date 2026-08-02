-- Create table with distribution and sort keys
CREATE TABLE titanic (
    PassengerId INT,
    Survived INT,
    Pclass INT,
    Name VARCHAR(200),
    Sex VARCHAR(10),
    Age FLOAT,
    SibSp INT,
    Parch INT,
    Ticket VARCHAR(50),
    Fare FLOAT,
    Cabin VARCHAR(50),
    Embarked VARCHAR(5)
)
DISTKEY(PassengerId)
SORTKEY(Pclass);

-- Load from S3
COPY titanic
FROM 's3://pranav-de-titanic-pipeline/titanic.csv'
IAM_ROLE 'your-role-arn'
FORMAT AS CSV
IGNOREHEADER 1
REGION 'ap-south-1';

-- Survival rate by class
SELECT
    pclass,
    COUNT(passengerid) AS total_people,
    SUM(survived::INT) AS alive,
    ROUND(AVG(survived::FLOAT) * 100, 1) AS survival_rate
FROM titanic
GROUP BY pclass
ORDER BY pclass;
