;WITH EmployeeCTE
          (
           Id,
           FullName,
           Salary,
           Evaluation,
           PhoneNumber,
           DepartmentId,
           FavoriteColor,
           RecordType
              )
          AS(
        SELECT
            Id,
            FullName,
            Salary,
            Evaluation,
            PhoneNumber,
            DepartmentId,
            FavoriteColor,
            'Current Employee'
        FROM Employees

        UNION ALL

        SELECT
            Id,
            FullName,
            Salary + (Salary * 10 / 100),
            Evaluation,
            PhoneNumber,
            DepartmentId,
            FavoriteColor,
            'Salary Increased 10%'
        FROM Employees
    )

 INSERT INTO EmployeeHistory(
    Id,
    FullName,
    Salary,
    Evaluation,
    PhoneNumber,
    DepartmentId,
    FavoriteColor,
    RecordType
)
 SELECT
     Id,
     FullName,
     Salary,
     Evaluation,
     PhoneNumber,
     DepartmentId,
     FavoriteColor,
     RecordType
 FROM EmployeeCTE;