INSERT INTO Employees (FirstName, LastName, Department, Salary)
VALUES ('Timosha', 'Rapunzel', 'IT', 50000),
('John', 'Davis', 'HR', 65000); -- добавляем в таблицу двух новых сотрудников

SELECT * 
FROM Employees; -- выводим всю информацию о всех сотрудниках

SELECT FirstName, LastName 
FROM Employees -- выводим имя и фамилию всех сотрудников
WHERE department = 'IT';

UPDATE Employees
SET salary = 65000.00
WHERE firstname = 'Alice' AND lastname = 'Smith'; -- обновляем зарплату Алисы Смитт

DELETE FROM EmployeeProjects
WHERE EmployeeID = 4;

DELETE FROM  Employees
WHERE EmployeeID = 4; --удаляем айди связанных таблиц чтобы произвести следующее удаление строки

DELETE FROM Employees
WHERE LastName = 'Prince'; -- удаляем информацию о сотруднике с фамилией Prince

SELECT * 
FROM Employees; -- выводим всех сотрудников после изменений в БД



