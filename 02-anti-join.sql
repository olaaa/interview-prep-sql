/*
 Задание 2. Отделы без сотрудников.

 Найди отделы без сотрудников тремя способами:
 1. через LEFT JOIN ... IS NULL;
 2. через NOT EXISTS;
 3. через NOT IN.

 Первые два способа дают одну строку: Security.
 Третий вернёт ноль строк — объясни вслух почему.

 Колонка результата: department (название отдела).
*/

SELECT d.name
FROM departments d
LEFT JOIN practice.employees e ON d.id = e.dept_id
WHERE e.id IS NULL;

SELECT d.name
FROM departments d
WHERE NOT EXISTS (
    SELECT 1 FROM employees e WHERE e.dept_id = d.id
);

SELECT d.name
FROM departments d
WHERE d.id NOT IN (
    SELECT DISTINCT (e.dept_id) FROM employees e
--     1, 2, 3, NULL
    );

/*
 Почему NOT IN вернул 0 строк.

 Подзапрос вернул 1, 2, 3, NULL (NULL — у Marina нет отдела).
 x NOT IN (1, 2, 3, NULL) = x <> 1 AND x <> 2 AND x <> 3 AND x <> NULL.
 Любое сравнение с NULL даёт NULL («неизвестно»).

 Security (4): true AND true AND true AND NULL = NULL.
 Отделы 1, 2, 3: есть false (например, 1 <> 1) — вся цепочка false.
 WHERE пропускает только true, поэтому строк 0.

 Вывод: с подзапросом писать NOT EXISTS, а не NOT IN.
 NOT IN можно только со списком констант: status NOT IN ('cancelled', 'refunded').
*/