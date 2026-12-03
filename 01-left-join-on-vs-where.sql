/*
 Задание 1. Условие в ON против WHERE при LEFT JOIN. Уровень: минимум.

 Для каждого отдела выведи сотрудников с зарплатой выше 330.
 Отделы, в которых таких сотрудников нет, тоже должны попасть в результат.
 Сортировка по departments.id, затем по employees.id.
 Потом перенеси условие на зарплату в WHERE и объясни вслух, какая строка пропала и почему.

 Ожидаемый результат (6 строк):
 department | employee
 Platform   | Alina
 Payments   | Darya
 Payments   | Evgeny
 Analytics  | Kira
 Analytics  | Lev
 Security   | NULL
*/

SELECT departments.name AS department, employees.name AS employee
FROM departments
LEFT JOIN employees ON employees.dept_id = departments.id
    AND employees.salary > 330
ORDER BY departments.id, employees.id;

/*
 Вывод.
 Условие на правую таблицу LEFT JOIN — в ON: оно решает, кто считается парой,
 а отдел без пары всё равно остаётся с NULL.
 В WHERE: у Security salary = NULL, NULL > 330 = NULL, WHERE пропускает только true —
 Security пропадает, LEFT JOIN превращается в INNER JOIN.
 Внимательно читать условие: «нет таких сотрудников», а не «нет сотрудников вообще».
*/
