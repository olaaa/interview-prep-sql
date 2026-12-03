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

SELECT MAX(salary) AS second_salary
FROM employees
WHERE salary < (SELECT MAX(e2.salary) FROM employees e2);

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

/*
 Способ 3. Через уровень зарплаты.

 Вторая по величине различная зарплата — это зарплата второго уровня (DENSE_RANK = 2, задание 9).
 Выведи её одной колонкой second_salary.

 Ожидаемый результат (1 строка):
 second_salary
 380

 Потом скажи вслух, что вернёт этот способ, если у всех зарплата 400.
*/

SELECT DISTINCT salary AS second_salary
FROM (SELECT salary,
             DENSE_RANK() OVER (ORDER BY salary DESC) AS drank
      FROM employees) t
WHERE drank = 2;

SELECT salary,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS drank
FROM employees
WHERE drank = 2;
SELECT salary,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS drank
FROM employees
WHERE DENSE_RANK() OVER (ORDER BY salary DESC) = 2;
/*
 Вывод к способу 3.
 Вторая по величине различная зарплата = уровень 2 = DENSE_RANK() = 2.
 Окно нельзя писать в WHERE, GROUP BY, HAVING — только в SELECT и ORDER BY.
 Порядок выполнения: FROM → WHERE → GROUP BY → HAVING → окна → SELECT → ORDER BY.
 Поэтому: окно считаем в подзапросе (FROM (...) t, алиас обязателен) или в WITH, фильтруем снаружи.
 Две ошибки, одна причина:
   WHERE drank = 2                      — column "drank" does not exist: WHERE не видит алиасы из SELECT;
   WHERE dense_rank() OVER (...) = 2    — window functions are not allowed in WHERE.
 На уровне 2 строк может быть несколько (Darya и Evgeny) — DISTINCT, зарплата у них одна.
 Если второй зарплаты нет — ноль строк: DENSE_RANK не агрегат, строку с NULL он не создаёт.
 В PostgreSQL нет QUALIFY (есть в Snowflake, BigQuery, DuckDB) — поэтому подзапрос.

 Итог по трём способам, если второй зарплаты нет:
   max с подзапросом — одна строка с NULL;
   DISTINCT + OFFSET — ноль строк;
   DENSE_RANK        — ноль строк.
*/
