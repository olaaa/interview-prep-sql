/*
 Задание 7. Уровень: минимум.

 Найди вторую по величине зарплату в компании.
 Равные зарплаты считаются одним значением.
 Напиши три способа: max с подзапросом, DISTINCT с OFFSET и DENSE_RANK.
 Для каждого способа скажи вслух, что он вернёт, если второй зарплаты нет.

 Ожидаемый результат (1 строка):
 second_salary
 380
*/

SELECT DISTINCT salary AS second_salary
FROM employees
ORDER BY salary DESC
LIMIT 1
OFFSET 1;

SELECT max(salary) AS second_salary
FROM employees
WHERE salary < (SELECT max(e2.salary) FROM employees e2);

/*
 Вывод.
 max с подзапросом: вторая зарплата = максимум среди зарплат меньше максимальной.
 Подзапрос в скобках ставится туда, где стоит число, и выполняется один раз.
 Агрегат без GROUP BY считает по всем строкам после WHERE и возвращает ровно одну строку.
 DISTINCT убирает повторы (380 и 380 — одно значение), LIMIT 1 OFFSET 1 — пропустить первое, взять одно.
 Без DISTINCT на данных 400, 400, 380 ответ был бы 400. Без ORDER BY OFFSET не имеет смысла.

 Если второй зарплаты нет (у всех 400):
 max с подзапросом — одна строка со значением NULL (агрегат по пустому набору);
 DISTINCT с OFFSET — ноль строк.
 Одна строка с NULL ≠ ноль строк: List с одним null против пустого List.
 В Java: queryForObject вернёт null в первом случае и бросит EmptyResultDataAccessException во втором.
 Чтобы и второй способ давал строку с NULL: SELECT (SELECT ... LIMIT 1 OFFSET 1) AS second_salary.

 Третий способ, DENSE_RANK, — после задания 9 (оконные функции).
*/

SELECT max(*);