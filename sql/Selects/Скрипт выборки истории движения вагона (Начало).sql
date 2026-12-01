use [KRR-PA-CNT-Railway]

declare @num int = 61236915

	--SELECT [id]
 --     ,[num]
 --     ,[id_arrival_car]
 --     ,[id_sap_incoming_supply]
 --     ,[doc_outgoing_car]
 --     ,[id_outgoing_car]
 --     ,[id_sap_outbound_supply]
 --     ,[note]
 --     ,[create]
 --     ,[create_user]
 --     ,[close]
 --     ,[close_user]
 --     ,[parent_id]
 --     ,[highlight_color]
 --     ,[id_usage_fee]
 --     ,[note2]
 -- FROM [KRR-PA-CNT-Railway].[IDS].[WagonInternalRoutes]
 -- where num=63992978
 -- order by 1 desc

    SELECT wio.[id]
	  ,wir.[id]
	  ,wir.[num]
      --,wir.[id_arrival_car]
      --,wir.[id_sap_incoming_supply]
      --,wir.[doc_outgoing_car]
      --,wir.[id_outgoing_car]
      --,wir.[id_sap_outbound_supply]
      --,wir.[note]
      --,wir.[create]
      --,wir.[create_user]
      --,wir.[close]
      --,wir.[close_user]
      --,wir.[parent_id]
      --,wir.[highlight_color]
      --,wir.[id_usage_fee]
      --,wir.[note2]
      --> Операция
      ,wio.[id_operation]
	  ,dir_wag_operations.[operation_name_ru]
      --,dir_wag_operations.[operation_name_en]
      --,dir_wag_operations.[operation_abbr_ru]
      --,dir_wag_operations.[operation_abbr_en]
      ,dir_wag_operations.[id_group]
      ,wio.[operation_start]
      ,wio.[operation_end]
	  --> Разметка
   --   ,wio.[id_condition]
	  --,dir_cond.[condition_name_ru]
   --   ,dir_cond.[condition_name_en]
   --   ,dir_cond.[condition_abbr_ru]
   --   ,dir_cond.[condition_abbr_en]
   --   ,dir_cond.[red]
   --   --> Состояние загрузки
   --   ,wio.[id_loading_status]
	  --,cur_load.[loading_status_ru] as current_loading_status_ru
	  --,cur_load.[loading_status_en] as current_loading_status_en
   --   --> Локомативы
   --   ,wio.[locomotive1]
   --   ,wio.[locomotive2]

  --    ,wio.[note]
  --    ,wio.[create]
  --    ,wio.[create_user]
  --    ,wio.[close]
  --    ,wio.[close_user]
  --    ,wio.[parent_id]
  --    ,wio.[con_change]
  --    ,wio.[con_change_user]
		----> Организация выполняющая операцию
  --    ,wio.[id_organization_service]
  --    ,curr_dir_org_service.[organization_service_ru] as current_organization_service_ru
  --    ,curr_dir_org_service.[organization_service_en] as current_organization_service_en
	  --
	  ,wim.id
	  --> Станция
      ,wim.[id_station]
	  ,dir_station.[station_name_ru]
      --,dir_station.[station_name_en]
      --,dir_station.[station_abbr_ru]
      --,dir_station.[station_abbr_en]
      ,dir_station.[exit_uz]
      ,dir_station.[station_uz]
      ,dir_station.[default_side]
      ,dir_station.[code]
      ,dir_station.[idle_time]
	   --> Путь
      ,wim.[id_way]
      ,dir_way.[id_park]
      ,dir_way.[position_park]
      ,dir_way.[position_way]
      ,dir_way.[way_num_ru]
      --,dir_way.[way_num_en]
      ,dir_way.[way_name_ru]
      --,dir_way.[way_name_en]
      --,dir_way.[way_abbr_ru]
      --,dir_way.[way_abbr_en]
      ,dir_way.[capacity]
      ,dir_way.[deadlock]
      ,dir_way.[crossing_uz]
      ,dir_way.[crossing_amkr]
      ,dir_way.[id_devision]
      ,dir_way.[dissolution]
      ,dir_way.[output_dissolution]
      ,dir_way.[way_close]
      ,dir_way.[way_delete]
      ,dir_way.[note]
      ,dir_way.[station_dissolution]
      ,wim.[way_start]
      ,wim.[way_end]
      ,wim.[id_outer_way]
      ,wim.[outer_way_start]
      ,wim.[outer_way_end]
      ,wim.[position]
      --,wim.[note]
      --,wim.[create]
      --,wim.[create_user]
      --,wim.[close]
      --,wim.[close_user]
      --,wim.[parent_id]
      ,wim.[id_wio]
      ,wim.[num_sostav]
      ,wim.[filing_start]
      ,wim.[filing_end]
	  --> Подача
      ,wim.[id_filing]
	  ,wf.[num_filing]
      ,wf.[type_filing]
	  --> цех 
      ,wf.[id_division]
	  ,dir_div_wf.[name_division_ru]
      --,dir_div_wf.[name_division_en]
      --,dir_div_wf.[division_abbr_ru]
      --,dir_div_wf.[division_abbr_en]
      ,dir_div_wf.[id_type_devision]
      ,dir_div_wf.[code]
      ,wf.[vesg]
      ,wf.[note]
      ,wf.[start_filing]
      ,wf.[end_filing]
      ,wf.[doc_received]
      ,wf.[create]
      ,wf.[create_user]
      ,wf.[change]
      ,wf.[change_user]
      ,wf.[close]
      ,wf.[close_user]
	  -->
	  ,wimc.[internal_doc_num]
      ,wimc.[id_weighing_num]
      ,wimc.[doc_received]
      ,wimc.[id_cargo]
      ,wimc.[id_internal_cargo]
      ,wimc.[empty]
      ,wimc.[vesg]
      ,wimc.[id_station_from_amkr]
      ,wimc.[id_division_from]
      ,wimc.[id_wim_load]
      ,wimc.[id_wim_redirection]
      ,wimc.[code_external_station]
      ,wimc.[id_station_on_amkr]
      ,wimc.[id_division_on]
      ,wimc.[create]
      ,wimc.[create_user]
      ,wimc.[change]
      ,wimc.[change_user]
      ,wimc.[close]
      ,wimc.[close_user]
      ,wimc.[parent_id]



  FROM [IDS].[WagonInternalOperation] as wio
	Left JOIN [IDS].[WagonInternalRoutes] as wir ON wir.id = wio.[id_wagon_internal_routes]
	Left JOIN [IDS].[WagonInternalMovement] as wim ON wim.id = 
	(
	select top (1) id FROM [IDS].[WagonInternalMovement] wim1 where wim1.[id_wagon_internal_routes] =wio.[id_wagon_internal_routes] AND 
		(
			(wim1.[id_wio] is not null AND wim1.[id_wio] = wio.id) OR 
			(wio.[id_operation] in (9) AND wio.operation_start >= wim1.[way_start] AND wio.operation_start <= wim1.[way_end]) OR 
			(wim1.[id_wio] is null) AND (not wio.id in (select wim2.[id_wio] FROM [IDS].[WagonInternalMovement] as wim2 where wim2.[id_wagon_internal_routes] =wio.[id_wagon_internal_routes] and wim2.[id_wio] is not null)) 
			AND (
			(wio.[id_operation] in (3) AND wim1.[way_start] = wio.[operation_end]) OR 
			
			(wio.[id_operation] not in (3,9) AND wim1.[way_start] = wio.operation_start) OR 
			(wio.[id_operation] not in (3,9) AND wim1.[way_end] = wio.[operation_end])
			)
		) 
	)

	Left JOIN [IDS].[Directory_WagonOperations] as dir_wag_operations ON dir_wag_operations.id =  wio.[id_operation]
	--> Справочник Разметка по прибытию
	Left JOIN IDS.Directory_ConditionArrival as dir_cond ON dir_cond.id = wio.[id_condition]
	--> Справочник Сотояния загрузки
	Left JOIN [IDS].[Directory_WagonLoadingStatus] as cur_load ON cur_load.id = wio.id_loading_status
	--> Справочник Организация
	Left JOIN [IDS].[Directory_OrganizationService] as curr_dir_org_service ON curr_dir_org_service.id = wio.[id_organization_service]
	--> Справочник Станции АМКР 
	Left JOIN IDS.Directory_Station as dir_station ON dir_station.id = wim.[id_station]
	--> Справочник путей АМКР 
	Left JOIN [IDS].[Directory_Ways] as dir_way ON dir_way.id = wim.[id_way]
	--> Подачи
	Left JOIN [IDS].[WagonFiling] as wf ON  wf.id = wim.[id_filing]
	--> 
	Left JOIN [IDS].[Directory_Divisions] as dir_div_wf ON dir_div_wf.id = wf.[id_division]

	Left JOIN [IDS].[WagonInternalMoveCargo] as wimc ON wimc.[id_wim_load] = wim.id

  where wio.[id_wagon_internal_routes] in (SELECT [id] FROM [IDS].[WagonInternalRoutes] where num=@num)--63992978
  order by 1 desc