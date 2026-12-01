use [KRR-PA-CNT-Railway]

declare @num int = 63535777
declare @id_wagons_rent int = 403318 --укажите id строки Directory_WagonsRent которую хотите удалить


SELECT TOP (1000) dir_rent.[id]
      ,dir_rent.[num]
      ,dir_rent.[id_operator]
	  ,dir_operator.operators_ru
	  ,dir_operator_group.[group]
      ,dir_rent.[id_limiting]
      ,dir_rent.[rent_start]
      ,dir_rent.[rent_end]
      ,dir_rent.[create]
      ,dir_rent.[create_user]
      ,dir_rent.[change]
      ,dir_rent.[change_user]
      ,dir_rent.[parent_id]
  FROM [IDS].[Directory_WagonsRent] as dir_rent
  		--> Справочник группы Операторов вагона
		Left JOIN IDS.Directory_OperatorsWagonsGroup as dir_operator_group ON dir_rent.id_operator =  dir_operator_group.id_operator
		--> Справочник Оператор вагона
		Left JOIN IDS.Directory_OperatorsWagons as dir_operator ON dir_rent.id_operator =  dir_operator.id
  where [num]= @num
  order by 1 desc

  --> проверка ссылок на аренды с прибытия и отправки (@id_wagons_rent укажите id строки Directory_WagonsRent которую хотите удалить)
  SELECT * FROM [IDS].[Arrival_UZ_Vagon] where [id_wagons_rent_arrival] = @id_wagons_rent
  SELECT * FROM [IDS].[Outgoing_UZ_Vagon] where [id_wagons_rent_arrival] = @id_wagons_rent or [id_wagons_rent_outgoing] = @id_wagons_rent
  --> !!Если ссылки существуют, необходимо заменить на предыдущую аренду поля [id_wagons_rent_arrival],[id_wagons_rent_outgoing]
