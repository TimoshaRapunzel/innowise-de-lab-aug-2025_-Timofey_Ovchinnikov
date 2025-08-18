 
CREATE
FUNCTION CalculateAnnualBonus(emp_id INT, emp_salary DECIMAL)
RETURNS DECIMAL AS $$ -- функция расчета фиксированной годовой премии 
BEGIN
    RETURN emp_salary * 0.10;
END;

$$ LANGUAGE plpgsql;

SELECT -- выводим потенциальный бонус для каждого сотрудника
	EmployeeID,
	FirstName,
	LastName,
	Salary,
	CalculateAnnualBonus(EmployeeID, Salary) AS Bonus
FROM
	Employees;

CREATE VIEW IT_Department_View AS --создаем представление для сотрудников из отдела 'IT'
SELECT
	EmployeeID,
	FirstName,
	LastName,
	Salary,
	Department
FROM
	Employees
WHERE
	Department = 'IT';

SELECT
	*
FROM
	IT_Department_View; -- проверка работы представления, но в отделе IT уже никого нет............
