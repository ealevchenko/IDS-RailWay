use [KRR-PA-CNT-Railway]
go

SELECT * 
FROM sys.objects 
WHERE RIGHT(type_desc, 10) = 'USER_TABLE' and schema_id =16--14,16,15,17
order by [name]

SELECT * 
FROM sys.objects 
WHERE RIGHT(type_desc, 8) = 'FUNCTION' and schema_id=17 and type = 'TF'

SELECT * 
FROM sys.objects 
WHERE RIGHT(type_desc, 9) = 'PROCEDURE'