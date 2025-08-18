CREATE TABLE Departments(
	DepartmentID SERIAl PRIMARY KEY,
	DepartmentName VARCHAR(50) UNIQUE NOT NULL,
	Location VARCHAR(50) --создаем таблицу 
);

ALTER TABLE Employees 
ADD COLUMN Email VARCHAR(100); --изменяем таблицу Employees добавляя новый столбец
	UPDATE Employees SET Email = 'alice.smith@example.com' WHERE FirstName = 'Alice' AND LastName = 'Smith';
	UPDATE Employees SET Email = 'bob.johnson@example.com' WHERE FirstName = 'Bob' AND LastName = 'Johnson';
	UPDATE Employees SET Email = 'charlie.brown@example.com' WHERE FirstName = 'Charlie' AND LastName = 'Brown';
	UPDATE Employees SET Email = 'eve.davis@example.com' WHERE FirstName = 'Eve' AND LastName = 'Davis';
	UPDATE Employees SET Email = 'timosha.rapunzel@example.com' WHERE FirstName = 'Timosha' AND LastName = 'Rapunzel';
	UPDATE Employees SET Email = 'john.davis@example.com' WHERE FirstName = 'John' AND LastName = 'Davis';
	UPDATE Employees SET Email = 'nikita.millerk@example.com' WHERE FirstName = 'Nikita' AND LastName = 'Millerk';
	UPDATE Employees SET Email = 'nikola.lemp@example.com' WHERE FirstName = 'Nikola' AND LastName = 'Lemp'; -- заполняем стоблец email

ALTER TABLE Employees
ADD CONSTRAINT UQ_Email UNIQUE (Email); --добавляем ограничение на столбец 

ALTER TABLE Departments 
RENAME COLUMN Location TO OfficeLocation; -- переименовываем столбец 

