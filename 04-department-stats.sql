/*
 Задание 4. Уровень: минимум.

 Сгруппируй сотрудников по dept_id и выведи для каждой группы
 count(*), count(dept_id) и среднюю зарплату, округлённую до одного знака.
 Объясни вслух, почему в последней строке два счётчика различаются.

 Ожидаемый результат (4 строки):
 dept_id | all_rows | non_null | avg_salary
 1       | 4        | 4        | 312.5
 2       | 4        | 4        | 307.5
 3       | 2        | 2        | 355.0
 NULL    | 1        | 0        | 150.0
*/

SELECT dept_id,
       COUNT(*) AS all_rows,
       COUNT(dept_id) AS non_null,
       ROUND(AVG(salary), 1) AS avg_salary
FROM employees
GROUP BY dept_id
ORDER BY dept_id;

SELECT COUNT(NULL);
/*
 Вывод.
 «Сгруппируй по X» — это GROUP BY X. В SELECT после него — только X и агрегаты.
 Все NULL в X попадают в одну группу; при ORDER BY X по возрастанию NULL — в конце (NULLS FIRST, чтобы в начале).
 count(*) считает строки, count(колонка) — только строки, где колонка не NULL:
 у Marina dept_id = NULL, поэтому 1 и 0.
 Все агрегаты, кроме count(*), пропускают NULL (avg делит на число не-NULL значений).
 Если значений не осталось (все NULL): count(x) = 0, а sum, avg, max, min = NULL.
 Пример: 100, 200, NULL → count(*) = 3, count(x) = 2, avg = 150;
         NULL, NULL, NULL → count(*) = 3, count(x) = 0, avg = NULL.
 Округление: round(x, 1) — только для numeric; для double precision нужно round(x::numeric, 1).
 avg от int возвращает numeric. DataGrip скрывает .0 при показе, psql показывает 355.0.
*/
