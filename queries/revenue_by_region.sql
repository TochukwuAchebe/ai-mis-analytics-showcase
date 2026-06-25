SELECT
  region,
  SUM(revenue) AS revenue,
  SUM(target_revenue) AS target_revenue,
  SUM(revenue) - SUM(target_revenue) AS variance
FROM mock_mis_data
WHERE month = :month
GROUP BY region
ORDER BY variance ASC;
