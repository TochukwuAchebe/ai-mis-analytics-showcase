SELECT
  region,
  AVG(churn_risk_score) AS avg_churn_risk,
  SUM(customers) AS customers
FROM mock_mis_data
WHERE month = :month
GROUP BY region
ORDER BY avg_churn_risk DESC;
