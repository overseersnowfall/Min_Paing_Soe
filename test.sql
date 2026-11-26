--3. Create a reliable key that allows the joining together of goal scorers, results, and shootouts.
ALTER TABLE results ADD COLUMN match_id TEXT;
ALTER TABLE shootouts ADD COLUMN match_id TEXT;
ALTER TABLE goalscorers ADD COLUMN match_id TEXT;

UPDATE results SET match_id = CONCAT(date, '_', home_team, '_', away_team);
UPDATE shootouts SET match_id = CONCAT(date, '_', home_team, '_', away_team);
UPDATE goalscorers SET match_id = CONCAT(date, '_', home_team, '_', away_team);

--4.Create a query that identifies which teams have won a penalty shootout after a 1-1 draw.

SELECT DISTINCT 
    s.winner
FROM results r
JOIN shootouts s 
    ON r.match_id = s.match_id
WHERE r.home_score = 1 
  AND r.away_score = 1
ORDER BY s.winner;

--5. Create a query that identifies the top goal scorer by tournament, and what percentage that equates to for all goals scored in the tournament.