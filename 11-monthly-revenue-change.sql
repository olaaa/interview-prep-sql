/*
 Задание 11. Уровень: минимум. Делаем по шагам: условие шага — ответ под ним — следующий шаг ниже.

 Итоговая задача: выручка по оплаченным заказам за каждый месяц, выручка предыдущего месяца
 и изменение к нему — в рублях и в процентах, округлённых до одного знака.
*/

/*
 Шаг 1.

 Посчитай выручку по месяцам: сумма оплаченных заказов (status = 'paid') за каждый месяц.
 Месяц выведи строкой вида 2025-01, колонки назови month и revenue.
 Список — по порядку месяцев.

 Ожидаемый результат (3 строки):
 month   | revenue
 2025-01 | 3400
 2025-02 | 3500
 2025-03 | 6600
*/

SELECT TO_CHAR(ordered_on, 'YYYY-MM') AS month,
       SUM(amount)                    AS revenue
FROM orders
WHERE status = 'paid'
GROUP BY month
ORDER BY month;


/*
 Вывод к шагу 1.
 «За каждый месяц» — группировать по выражению, а не по колонке: to_char(ordered_on, 'YYYY-MM').
 PostgreSQL группирует по одинаковым строкам '2025-01'; «месяцем» группу делает шаблон, выбрасывающий день.
 YYYY-MM сортируется как даты (год впереди, месяц с ведущим нулём); MM.YYYY — сломает порядок.
 Альтернатива с типом даты: date_trunc('month', ordered_on) → первое число месяца.
 Алиас из SELECT: видят ORDER BY (после SELECT) и GROUP BY (исключение PostgreSQL); WHERE и HAVING — нет.
*/

/*
 Шаг 2.

 Рядом с выручкой каждого месяца покажи выручку предыдущего месяца, колонка prev.
 У первого месяца предыдущего нет — там пусто (NULL).

 Ожидаемый результат (3 строки):
 month   | revenue | prev
 2025-01 | 3400    | NULL
 2025-02 | 3500    | 3400
 2025-03 | 6600    | 3500
*/

SELECT *,
       LAG(revenue) OVER (ORDER BY month) AS prev
FROM (SELECT TO_CHAR(ordered_on, 'YYYY-MM') AS month,
             SUM(amount)                    AS revenue
      FROM orders
      WHERE status = 'paid'
      GROUP BY month) gbm
ORDER BY month;
/*
 Вывод к шагу 2.
 «Значение из предыдущей строки», «по сравнению с прошлым месяцем» — LAG(x) OVER (ORDER BY порядок).
 ORDER BY внутри OVER задаёт, какая строка предыдущая. У первой строки предыдущей нет — NULL.
 Внутри LAG(...) и внутри OVER (...) алиасы из SELECT не видны (окна считаются раньше SELECT):
   LAG(revenue)       — column "revenue" does not exist;
   OVER (ORDER BY month) — column "month" does not exist.
 Решение — подзапрос: внутри группировка (month, revenue), снаружи LAG по уже готовым колонкам.
*/

/*
 Шаг 3.

 Добавь изменение к предыдущему месяцу: на сколько выросла выручка (колонка diff)
 и на сколько процентов (колонка pct, округлить до одного знака).
 У первого месяца сравнивать не с чем — там пусто.

 Ожидаемый результат (3 строки):
 month   | revenue | prev | diff | pct
 2025-01 | 3400    | NULL | NULL | NULL
 2025-02 | 3500    | 3400 | 100  | 2.9
 2025-03 | 6600    | 3500 | 3100 | 88.6
*/

SELECT *,
       revenue - prev                                              AS diff,
       ROUND((revenue::NUMERIC - prev) / NULLIF(prev, 0) * 100, 1) AS pct
FROM (SELECT *,
             LAG(revenue) OVER (ORDER BY month) AS prev
      FROM (SELECT TO_CHAR(ordered_on, 'YYYY-MM') AS month,
                   SUM(amount)                    AS revenue
            FROM orders
            WHERE status = 'paid'
            GROUP BY month) gbm) t
ORDER BY month;
/*
 Вывод к шагу 3.
 Алиас из SELECT не виден и соседним выражениям того же SELECT: revenue - prev рядом с AS prev —
 column "prev" does not exist. Все колонки SELECT считаются одновременно; алиас становится колонкой
 только снаружи. Решение: повторить выражение или ещё один уровень подзапроса.

 Целочисленное деление, как в Java: amount int, sum(int) — bigint, LAG — bigint;
 100 / 3400 = 0, поэтому pct был 0. Нужен дробный результат (проценты, доли, средние) —
 хотя бы одно число к numeric: x::numeric или литерал 100.0.
 numeric — точное десятичное число, в Java BigDecimal. Деньги в PostgreSQL: numeric(p, 2),
 не double precision (неточный) и не money.

 Деление на ноль (prev = 0) — ERROR: division by zero, весь запрос падает.
 Защита: x / NULLIF(prev, 0) — при prev = 0 будет NULL вместо ошибки.
*/
