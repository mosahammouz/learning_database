CREATE FUNCTION GetDepartmentNameByEmpId (@id INT)
 RETURNS NVARCHAR(20)
    AS BEGIN
    DECLARE @ans NVARCHAR(20); --40 Bytes (2 byte for each char)
  SELECT @ans = Departments.DepartmentName
    FROM Departments
    JOIN Employees
    ON Employees.DepartmentId = Departments.DepartmentId
    WHERE Employees.Id  = @id;
    RETURN @ans;
end;
GO