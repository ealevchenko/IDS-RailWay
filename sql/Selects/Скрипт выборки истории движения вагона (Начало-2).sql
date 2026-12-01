use [KRR-PA-CNT-Railway]

--SELECT wim2.id_wio FROM [IDS].[WagonInternalMovement] AS wim2 WHERE wim2.id_wagon_internal_routes = 1269660 AND wim2.id_wio is not null

	SELECT
	wim.[id]
      ,wim.[id_wagon_internal_routes]
      ,wim.[id_station]
      ,wim.[id_way]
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
      ,wim.[parent_id]
      ,wim.[id_wio]
	  --> Операция
	  ,wio.[id]
      --,wio.[id_wagon_internal_routes]
      ,wio.[id_operation]
      ,wio.[operation_start]
      ,wio.[operation_end]
      ,wio.[id_condition]
      ,wio.[id_loading_status]
      ,wio.[locomotive1]
      ,wio.[locomotive2]
      --,wio.[note]
      --,wio.[create]
      --,wio.[create_user]
      --,wio.[close]
      --,wio.[close_user]
      ,wio.[parent_id]
      --,wio.[con_change]
      --,wio.[con_change_user]
      ,wio.[id_organization_service]


      ,wim.[num_sostav]
      ,wim.[filing_start]
      ,wim.[filing_end]
      ,wim.[id_filing]
	  --> Подача
      ,wim.[id_filing]
	  ,wf.[num_filing]
      ,wf.[type_filing]
	  --> цех 
      ,wf.[id_division]
	  ,dir_div_wf.[name_division_ru]
      ,dir_div_wf.[name_division_en]
      ,dir_div_wf.[division_abbr_ru]
      ,dir_div_wf.[division_abbr_en]
      ,dir_div_wf.[id_type_devision]
      ,dir_div_wf.[code]
      ,wf.[vesg]
      --,wf.[note]
      ,wf.[start_filing]
      ,wf.[end_filing]
      ,wf.[doc_received]
      --,wf.[create]
      --,wf.[create_user]
      --,wf.[change]
      --,wf.[change_user]
      --,wf.[close]
      --,wf.[close_user]


	FROM [IDS].[WagonInternalMovement] as wim
	--> Операции
	Left JOIN [IDS].[WagonInternalOperation] as wio ON wio.id = (
	    SELECT top(1) wio1.[id] FROM [IDS].[WagonInternalOperation] AS wio1 
		WHERE (wio1.[id_wagon_internal_routes] = wim.[id_wagon_internal_routes] AND
		( 
			(wim.id_wio is not null AND wio1.[id]=wim.id_wio) 
			OR (wim.id_wio is null AND (wio1.id not in (SELECT wim2.id_wio FROM [IDS].[WagonInternalMovement] AS wim2 WHERE wim2.id_wagon_internal_routes = wim.[id_wagon_internal_routes] AND wim2.id_wio is not null)) AND ((wio1.[operation_start] = wim.[way_start]) OR (wio1.[operation_end] = wim.[way_end])))
			)
		)
	)
	--> Подачи
	Left JOIN [IDS].[WagonFiling] as wf ON  wf.id = wim.[id_filing]
	--> Цех
	Left JOIN [IDS].[Directory_Divisions] as dir_div_wf ON dir_div_wf.id = wf.[id_division]


	where wim.[id_wagon_internal_routes] in (SELECT wir1.[id] FROM [IDS].[WagonInternalRoutes] wir1 where wir1.num=63992978)
	order by 1 desc