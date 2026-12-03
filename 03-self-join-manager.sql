/*
 Задание 3. Самосоединение. Уровень: минимум.

 Выведи каждого сотрудника и его руководителя.
 Сотрудник без руководителя тоже должен попасть в результат.
 Сортировка по employees.id.

 Ожидаемый результат (11 строк):
 employee | manager
 Alina    | NULL
 Bogdan   | Alina
 Varvara  | Alina
 German   | Bogdan
 Darya    | Alina
 Evgeny   | Darya
 Zhanna   | Darya
 Igor     | Evgeny
 Kira     | Alina
 Lev      | Kira
 Marina   | Alina
*/

SELECT e.name AS employee, em.name AS manager
FROM employees e
LEFT JOIN employees em ON e.manager_id = em.id
ORDER BY e.id;

/*
 Вывод.
 Самосоединение — таблица соединяется сама с собой, поэтому обязательны два разных алиаса (e и em).
 LEFT JOIN, а не JOIN: иначе пропадёт Alina, у которой manager_id = NULL.
 Одинаковые имена колонок (name, name) — переименовать через AS.
 ORDER BY писать всегда, когда в условии есть порядок: без него порядок строк не гарантирован.
*/
