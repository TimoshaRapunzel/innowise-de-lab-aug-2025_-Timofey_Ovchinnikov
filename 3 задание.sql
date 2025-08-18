CREATE USER hr_user WITH PASSWORD '1234'; -- создаем нового пользователя

GRANT SELECT ON Employees TO hr_user; -- предоставляем привелегию SELECT

SELECT * FROM Employees; -- проверили, работает ли запрос на пользователе hr_user - работает
INSERT INTO Employees (FirstName, LastName, Department, Salary) VALUES
('Alice', 'Smith', 'HR', 60000.00); -- проверили, работает ли инсерт - недостаточно прав*/

GRANT INSERT, UPDATE ON Employees TO hr_user; --выдаем права на вставку\обновление таблицы 
GRANT USAGE, SELECT, UPDATE ON SEQUENCE employees_employeeid_seq TO hr_user;

INSERT INTO Employees (FirstName, LastName, Department, Salary) 
VALUES ('Alice', 'Smith', 'HR', 60000.00); -- проверили, работает ли инсерт теперь - работает