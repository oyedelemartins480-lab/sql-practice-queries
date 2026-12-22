-- 1. Average score per course
SELECT code, ROUND(AVG(score), 1) AS average FROM results GROUP BY code ORDER BY average DESC;
-- 2. Students with no results yet
SELECT name FROM students s WHERE NOT EXISTS (SELECT 1 FROM results r WHERE r.student_id = s.id);
-- 3. Top student in each course
SELECT code, name, score FROM (
  SELECT r.code, s.name, r.score, RANK() OVER (PARTITION BY r.code ORDER BY r.score DESC) AS pos
  FROM results r JOIN students s ON s.id = r.student_id) WHERE pos = 1;
-- 4. Unit-weighted average per student
SELECT s.name, ROUND(1.0 * SUM(r.score * c.units) / SUM(c.units), 2) AS weighted
  FROM results r JOIN students s ON s.id = r.student_id JOIN courses c ON c.code = r.code
  GROUP BY s.id ORDER BY weighted DESC;
-- 5. Who failed anything (below 40)?
SELECT s.name, r.code, r.score FROM results r JOIN students s ON s.id = r.student_id WHERE r.score < 40;
