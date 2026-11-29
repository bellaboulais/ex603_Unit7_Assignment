SELECT a.account_id, a.name,
       ROUND(SUM(p.play_duration_seconds) / 60.0, 1) AS minutes
FROM   accounts a
JOIN   plays p ON p.user_id = a.account_id
WHERE  p.played_at >= TIMESTAMP '2025-12-01 00:00:00'
  AND  p.played_at <  TIMESTAMP '2026-01-01 00:00:00'
GROUP  BY a.account_id, a.name
ORDER  BY minutes DESC NULLS LAST, a.account_id ASC
LIMIT  20;

-- Hint: idx_plays_played_at already exists. Look closely at the WHERE clause. 
-- Is the indexed column changed before it is compared?