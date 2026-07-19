DECLARE @startDate datetime, @endDate datetime;
SELECT @startDate = getdate(), @endDate = getdate();

;WITH myCte AS
          (
              SELECT 1 AS RowNumber,
                     @startDate AS StartDate
                      ,'W - '+convert(varchar(2),
                      DATEPART( wk, @startDate))+' / D ('+convert(varchar(2),@startDate,106)+')' as 'WeekNumber'

          )

 select RowNumber,Convert(varchar(10),StartDate,105)  as StartDate ,WeekNumber from myCTE ;