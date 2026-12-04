/*
 Задание 8. Уровень: минимум.

 Найди вторую по величине различную зарплату в каждом отделе.
 Сортировка по departments.id.
 Скажи вслух, какой ответ для отдела Payments дал бы ROW_NUMBER вместо DENSE_RANK.

 Ожидаемый результат (3 строки):
 department | salary
 Platform   | 320
 Payments   | 290
 Analytics  | 350
*/

SELECT department, salary
FROM (SELECT DISTINCT d.id                                                       AS department_id,
                      d.name                                                     AS department,
                      e.salary                                                   AS salary,
                      DENSE_RANK() OVER (PARTITION BY d.id ORDER BY salary DESC) AS dr
      FROM employees e
               JOIN departments d ON e.dept_id = d.id) drt
WHERE drt.dr = 2
ORDER BY department_id;
/*
 Вывод.
 «В каждом отделе» — PARTITION BY d.id: уровни считаются заново внутри каждого отдела.
 Фильтр по окну — снаружи (подзапрос), как в задании 7.
 DISTINCT в подзапросе применяется после окна: две строки Platform | 320 | 2 (Bogdan, Varvara) склеиваются в одну.
 ORDER BY внутри подзапроса не нужен: его порядок не сохраняется во внешнем запросе, сортировать снаружи.

 ROW_NUMBER вместо DENSE_RANK для Payments (380, 380, 290, 180): номера 1, 2, 3, 4,
 на втором месте — вторая 380. Ответ 380 — это вторая строка, а не вторая различная зарплата.
 «Вторая различная» — DENSE_RANK, «вторая строка» — ROW_NUMBER. На собеседовании уточнить, что имеется в виду.
*/
