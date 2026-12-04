/*
 Задание 12. Уровень: минимум.

 Для всех заказов клиента с id = 3 в порядке ordered_on выведи дату, сумму,
 число дней с предыдущего заказа и сумму следующего заказа.

 Ожидаемый результат (5 строк):
 ordered_on | amount | days_since_prev | next_amount
 2025-02-10 | 300    | NULL            | 300
 2025-02-11 | 300    | 1               | 900
 2025-02-12 | 900    | 1               | 400
 2025-02-14 | 400    | 2               | 2500
 2025-03-15 | 2500   | 29              | NULL
*/

SELECT ordered_on,
       amount,
       ordered_on - LAG(ordered_on) OVER (ORDER BY ordered_on) AS days_since_prev,
       LEAD(amount) OVER (ORDER BY ordered_on) next_amount
FROM orders
WHERE customer_id = 3
ORDER BY ordered_on;
/*
 Вывод.
 «Следующий заказ», «следующее значение» — LEAD(x) OVER (ORDER BY …), зеркало LAG; у последней строки NULL.
 «Сколько дней прошло с прошлого» — дата минус дата: в PostgreSQL date - date = целое число дней.
 С результатом окна можно считать прямо в выражении: ordered_on - LAG(ordered_on) OVER (...).
 WHERE выполняется до окна: окно видит только заказы клиента 3.
 Для всех клиентов сразу — убрать WHERE и добавить PARTITION BY customer_id,
 иначе LAG возьмёт «предыдущий» заказ другого клиента.
 AS перед алиасом колонки необязателен: LEAD(amount) OVER (...) next_amount.
*/
