SELECT employee.id, employee.first_name, employee.last_name 
FROM employee
LEFT JOIN "team" 
ON employee.id = team.employee_id 
WHERE team.id IS NULL;

SELECT employee.id, employee.first_name, employee.last_name 
FROM "employee" 
LEFT JOIN "Leave" 
ON employee.id = Leave.employee_id 
WHERE Leave.id IS NULL;

SELECT Leave.id, Leave.start_date, Leave.end_date, employee.first_name,employee.last_name,team.name 
INNER JOIN employee 
ON Leave.employee_id = employee.id
LEFT JOIN equipe
INNER JOIN employee ON Leave.employee_id = employee.id
ON employee.equipe_id = equie.id
ORDER BY Leave.start_date DESC;

SELECT employee.contract_type, COUNT(employee.id)
FROM employee
GROUP BY employee.contract_type
ORDER BY COUNT(employee.id) DESC;

SELECT COUNT(Leave.id)
FROM Leave
WHERE CURRENT_DATE >= Leave.start_date
AND CURRENT_DATE <= Leave.end_date;

SELECT employee.id AS employee_id, employee.last_name, employee.first_name,team.name AS equipe_name
FROM employee
INNER JOIN Leave ON employee.id = Leave.employee_id -- Lier l'employé à son congé
LEFT JOIN team ON employee.equipe_id = team.id    -- Lier l'employé à son équipe (LEFT JOIN car l'équipe est facultative)
WHERE CURRENT_DATE >= Leave.start_date
AND CURRENT_DATE <= Leave.end_date;