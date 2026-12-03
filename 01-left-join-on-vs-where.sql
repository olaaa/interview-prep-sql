SELECT departments.name AS department, employees.name AS employee
FROM departments
LEFT JOIN employees ON employees.dept_id = departments.id
    AND employees.salary > 330
ORDER BY departments.id, employees.id;
