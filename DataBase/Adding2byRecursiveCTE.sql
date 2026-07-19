DECLARE @RowNo int = 0;
;WITH RowCteMousa AS
          (
              SELECT @RowNo AS RowNumber
              UNION ALL
              SELECT RowNumber + 2  --algo
              FROM RowCteMousa
              WHERE RowNumber < 20 --Termination
          )

 SELECT *
 FROM RowCteMousa;