/*
 Задание 10. Уровень: минимум.

 Выведи ровно двух сотрудников с наибольшей зарплатой в каждом отделе
 вместе с их номером в отделе. При равных зарплатах раньше идёт сотрудник с меньшим id.
 Затем выведи по одному самому высокооплачиваемому сотруднику отдела
 вторым способом, через DISTINCT ON.

 Ожидаемый результат: два сотрудника на отдел (6 строк):
 department | rn | employee | salary
 Platform   | 1  | Alina    | 400
 Platform   | 2  | Bogdan   | 320
 Payments   | 1  | Darya    | 380
 Payments   | 2  | Evgeny   | 380
 Analytics  | 1  | Lev      | 360
 Analytics  | 2  | Kira     | 350

 Ожидаемый результат: один сотрудник на отдел (3 строки):
 department | employee | salary
 Platform   | Alina    | 400
 Payments   | Darya    | 380
 Analytics  | Lev      | 360
*/

SELECT *
FROM (SELECT d.name                                                           AS department,
             e.name                                                           AS employee,
             e.salary                                                         AS salary,
             ROW_NUMBER() OVER (PARTITION BY d.id ORDER BY salary DESC, e.id) AS rn
      FROM employees e
               JOIN departments d ON e.dept_id = d.id) rnt
WHERE rn < 3;

SELECT DISTINCT ON (d.id)
    d.name AS department,
    e.name AS employee,
    e.salary AS salary
FROM employees e
JOIN departments d ON e.dept_id = d.id
ORDER BY d.id, e.salary DESC, e.id;
/*
 Вывод.
 «Ровно N лучших в каждой группе» — ROW_NUMBER() OVER (PARTITION BY группа ORDER BY метрика DESC, id),
 фильтр rn <= N снаружи. Именно ROW_NUMBER: RANK и DENSE_RANK дали бы равным одинаковый номер,
 и в группу попало бы больше N (в Payments Darya и Evgeny обе 380).
 id в ORDER BY — кто из равных выше.

 «По одному на группу» в PostgreSQL короче — DISTINCT ON, без окна и подзапроса:
 SELECT DISTINCT ON (группа) … ORDER BY группа, порядок_внутри_группы.
 DISTINCT ON (группа) — по одной строке на значение группы («различные по группе»);
 какая останется — первая по ORDER BY. ORDER BY обязан начинаться с колонок DISTINCT ON,
 чтобы строки группы стояли рядом; остальное в ORDER BY решает, кто в группе первый.
 Обычный DISTINCT — убирает строки, у которых совпадают все колонки SELECT.

 Это разные операции, не «DISTINCT поуже»:
 DISTINCT выкидывает только дубликаты: строки, отличающиеся хоть одной колонкой, остаются все.
 DISTINCT ON на одинаковость не смотрит: в каждой группе оставляет одну первую строку по ORDER BY
 и выкидывает все остальные строки группы, даже совсем разные
 (в отделе 1 Bogdan, Varvara, German — не дубликаты Alina, но выкинуты).
*/
