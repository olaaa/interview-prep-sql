/*
 Задание 10. Топ-N в группе. Уровень: минимум.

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

