/*
 Задание 5. Уровень: минимум.

 Найди клиентов, у которых с 1 февраля 2025 года не меньше двух оплаченных заказов
 (status = 'paid') и средняя сумма такого заказа не ниже 800.
 Выведи число заказов и среднюю сумму, округлённую до одного знака.
 Сортировка по убыванию средней суммы.

 Подсказка: реши для каждого из трёх условий, куда оно идёт — в WHERE или в HAVING.

 Ожидаемый результат (2 строки):
 customer | orders_count | avg_amount
 Rita     | 4            | 1000.0
 Semyon   | 3            | 866.7
*/

SELECT c.name AS customer,
       count(*) AS orders_count,
       round(avg(o.amount), 1) AS avg_amount
FROM orders o
JOIN customers c ON o.customer_id = c.id
WHERE o.ordered_on >= DATE '2025-02-01' AND o.status = 'paid'
GROUP BY c.id
HAVING count(*) >= 2 AND avg(o.amount) >= 800
ORDER BY avg(o.amount) DESC ;

/*
 Вывод.
 WHERE — условия на строки до группировки (дата, статус), HAVING — на группы после (count, avg).
 В HAVING сравнивать точное значение: avg(x) >= 800, а не round(avg(x), 1) >= 800
 (799.96 округлится до 800.0 и пройдёт). Округлять только то, что выводишь.
 Группировать по ключу (c.id), а не по имени: у двух клиентов может быть одно имя.
 GROUP BY c.id + c.name в SELECT работает, потому что c.id — первичный ключ
 (функциональная зависимость, PostgreSQL 9.1+). Надёжнее и понятнее: GROUP BY c.id, c.name.
 Фильтр по одной таблице при обычном JOIN — в WHERE, а не в ON.
 Даты — только в ISO: DATE '2025-02-01'. '01-02-2025' при DateStyle MDY = 2 января.
 При нескольких таблицах — алиас у каждой колонки (o.status), иначе «column reference is ambiguous».
*/
