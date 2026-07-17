DROP PROCEDURE IF EXISTS p_GetDepartmentName_Employees;
GO

CREATE PROCEDURE  p_GetAllByDepartment_Employees (@department_id INT)

AS BEGIN
 SELECT * FROM Employees
    WHERE DepartmentId = @department_id;

END