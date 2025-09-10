
-- Q7


SELECT 
    p.name AS 名前,
    p.position AS ポジション,
    c.name AS 所属クラブ,
    COUNT(g.id) AS ゴール数
FROM players p
LEFT JOIN goals g 
    ON p.id = g.player_id
LEFT JOIN countries c 
    ON p.country_id = c.id
GROUP BY p.id, p.name, p.position, c.name
ORDER BY ゴール数 DESC;


-- Q8

SELECT 
    p.position AS ポジション,
    COUNT(g.id) AS ゴール数
FROM players p
LEFT JOIN goals g
    ON p.id = g.player_id
GROUP BY p.position
ORDER BY ゴール数 DESC;


-- Q9

SELECT 
    birth AS 誕生日,
    TIMESTAMPDIFF(YEAR, birth, '2014-06-13') AS 年齢,
    name AS 名前,
    position AS ポジション
FROM players
ORDER BY 年齢 DESC;


-- Q10


SELECT 
  COUNT(g.goal_time) AS own_goal_count
FROM goals g
WHERE g.player_id IS NULL;


-- Q11

SELECT 
    c.group_name,
    COUNT(g.id) AS total_goals
FROM 
    goals g
    INNER JOIN players p ON g.player_id = p.id
    INNER JOIN countries c ON p.country_id = c.id
    INNER JOIN pairings pr ON g.pairing_id = pr.id
WHERE 
    pr.kickoff BETWEEN '2014-06-13' AND '2014-06-27'
GROUP BY 
    c.group_name
ORDER BY 
    c.group_name;


-- Q12

SELECT 
    CASE 
        WHEN CAST(g.goal_time AS UNSIGNED) <= 45 
            THEN CONCAT('前半', g.goal_time, '分')
        ELSE CONCAT('後半', CAST(g.goal_time AS UNSIGNED) - 45, '分')
    END AS goal_time
FROM 
    goals g
    INNER JOIN players p ON g.player_id = p.id
    INNER JOIN countries c ON p.country_id = c.id
    INNER JOIN pairings pr ON g.pairing_id = pr.id
WHERE 
    pr.id = 103
    AND c.name = 'コロンビア'
ORDER BY 
    CAST(g.goal_time AS UNSIGNED);
