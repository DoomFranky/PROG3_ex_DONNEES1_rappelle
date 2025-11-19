SELECT employee.id, employee.first_name, employee.last_name 
FROM employee
LEFT JOIN team 
ON employee.team_id = team.id
WHERE team_id IS NULL
;

SELECT employee.id, employee.first_name, employee.last_name 
FROM employee 
RIGHT JOIN leave 
ON employee.id = leave.employee_id 
WHERE leave.id IS NULL;

SELECT leave.id, leave.start_date, leave.end_date, employee.first_name,employee.last_name,team.last_name
FROM employee
INNER JOIN leave
ON leave.employee_id = employee.id
LEFT JOIN team
ON employee.team_id = team.id
ORDER BY leave.start_date DESC;

SELECT employee.contract_type, COUNT(employee.id)
FROM employee
GROUP BY employee.contract_type
ORDER BY COUNT(employee.id) DESC;

SELECT COUNT(leave.id)
FROM leave
WHERE CURRENT_DATE >= leave.start_date
AND CURRENT_DATE <= leave.end_date;

SELECT employee.id , employee.last_name, employee.first_name,team.name
FROM employee
INNER JOIN leave ON employee.id = leave.employee_id
LEFT  JOIN team  ON employee.team_id = team.id
WHERE CURRENT_DATE >= leave.start_date
AND CURRENT_DATE <= leave.end_date;