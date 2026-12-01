use [KRR-PA-CNT-Railway]

declare @num int = 61236915

SELECT TOP (1000) [id]
      ,[num]
      ,[id_arrival_car]
      ,[id_sap_incoming_supply]
      ,[doc_outgoing_car]
      ,[id_outgoing_car]
      ,[id_sap_outbound_supply]
      ,[note]
      ,[create]
      ,[create_user]
      ,[close]
      ,[close_user]
      ,[parent_id]
      ,[highlight_color]
      ,[id_usage_fee]
      ,[note2]
  FROM [IDS].[WagonInternalRoutes]
  where num=@num
  order by 1 desc

  SELECT TOP (1000) [id]
      ,[id_wagon_internal_routes]
      ,[id_operation]
      ,[operation_start]
      ,[operation_end]
      ,[id_condition]
      ,[id_loading_status]
      ,[locomotive1]
      ,[locomotive2]
      ,[note]
      ,[create]
      ,[create_user]
      ,[close]
      ,[close_user]
      ,[parent_id]
      ,[con_change]
      ,[con_change_user]
      ,[id_organization_service]
  FROM [IDS].[WagonInternalOperation]
  where [id_wagon_internal_routes] = (SELECT TOP(1) [id] FROM [IDS].[WagonInternalRoutes] where num=@num ORDER BY 1 DESC)
  order by 1 desc

  SELECT TOP (1000) [id]
      ,[id_wagon_internal_routes]
      ,[id_station]
      ,[id_way]
      ,[way_start]
      ,[way_end]
      ,[id_outer_way]
      ,[outer_way_start]
      ,[outer_way_end]
      ,[position]
      ,[note]
      ,[create]
      ,[create_user]
      ,[close]
      ,[close_user]
      ,[parent_id]
      ,[id_wio]
      ,[num_sostav]
      ,[filing_start]
      ,[filing_end]
      ,[id_filing]
  FROM [IDS].[WagonInternalMovement]
    where [id_wagon_internal_routes] =(SELECT TOP(1) [id] FROM [IDS].[WagonInternalRoutes] where num=@num ORDER BY 1 DESC)
  order by 1 desc

  --  SELECT TOP (1000) [id]
  --    ,[id_wagon_internal_routes]
  --    ,[id_station]
  --    ,[id_way]
  --    ,[way_start]
  --    ,[way_end]
  --    ,[id_outer_way]
  --    ,[outer_way_start]
  --    ,[outer_way_end]
  --    ,[position]
  --    ,[note]
  --    ,[create]
  --    ,[create_user]
  --    ,[close]
  --    ,[close_user]
  --    ,[parent_id]
  --    ,[id_wio]
  --    ,[num_sostav]
  --    ,[filing_start]
  --    ,[filing_end]
  --    ,[id_filing]
  --FROM [KRR-PA-CNT-Railway].[IDS].[WagonInternalMovement]
  --  where [id_wagon_internal_routes] =1269660 and [id_wio] is null
  --order by 1 desc

  select *
    FROM [KRR-PA-CNT-Railway].[IDS].[WagonInternalOperation]
  where [id_wagon_internal_routes] =1269660 and 
  ((id in (select [id_wio] FROM [IDS].[WagonInternalMovement] where [id_wagon_internal_routes] =1269660 and [id_wio] is not null)) or
  
  
  (not id in (select [id_wio] FROM [IDS].[WagonInternalMovement] where [id_wagon_internal_routes] =1269660 and [id_wio] is not null) and
	([operation_start] in (select [way_start] FROM [IDS].[WagonInternalMovement] where [id_wagon_internal_routes] =1269660 and [id_wio] is null) or 
	[operation_end] in (select [way_end] FROM [IDS].[WagonInternalMovement] where [id_wagon_internal_routes] =1269660 and [id_wio] is null))))
  order by 1 desc

 -- select id FROM [IDS].[WagonInternalMovement] where [id_wagon_internal_routes] =1269660 and () 
	
	--(([id_wio] is not null and [id_wio] = [id_wio]) or
	--([id_wio] is null  and id  ))