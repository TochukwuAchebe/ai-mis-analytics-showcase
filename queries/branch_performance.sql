SELECT
  branch,
  region,
  revenue,
  target_revenue,
  avg_wait_minutes,
  customers
FROM mock_mis_data
WHERE month = :month
ORDER BY avg_wait_minutes DESC;
