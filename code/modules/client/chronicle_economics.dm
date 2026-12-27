/datum/chronicle/proc/build_economics_snapshot()
	return list(
		"treasury_balance" = SStreasury ? SStreasury.discretionary_fund?.balance : 0,
		"treasury" = build_treasury_snapshot(),
		"economy" = build_economy_snapshot(),
		"ships" = build_ship_activity_snapshot(),
		"buckets" = build_navigator_bucket_snapshot(),
		"contracts" = build_contracts_snapshot(),
		"royal_favors" = build_royal_favors_snapshot(),
		"materials" = build_material_flow_snapshot(),
		"crown_expenses" = build_crown_expense_snapshot(),
		"ventures" = build_ventures_snapshot(),
	)

/datum/chronicle/proc/build_crown_expense_snapshot()
	var/list/groups = list()
	var/total = 0
	for(var/mechanism in GLOB.treasury_flow_order)
		var/list/by_role = GLOB.treasury_expense_ledger[mechanism]
		if(!length(by_role))
			continue
		var/list/rows = list()
		var/group_total = 0
		for(var/role in by_role)
			var/amount = by_role[role]
			if(amount <= 0)
				continue
			group_total += amount
			rows += list(list("name" = role, "amount" = amount))
		if(!length(rows))
			continue
		sortTim(rows, GLOBAL_PROC_REF(cmp_treasury_role_desc))
		total += group_total
		groups += list(list(
			"name" = mechanism,
			"rows" = rows,
			"total" = group_total,
		))
	return list(
		"groups" = groups,
		"total" = total,
	)

/datum/chronicle/proc/build_material_flow_snapshot()
	var/list/outstanding = build_material_demand_outstanding()
	var/list/in_bucket = GLOB.material_ledger[MATERIAL_FLOW_IN]
	var/list/out_bucket = GLOB.material_ledger[MATERIAL_FLOW_OUT]
	var/list/paths = list()
	for(var/source in in_bucket)
		var/list/by_source = in_bucket[source]
		for(var/path in by_source)
			paths |= path
	for(var/source in out_bucket)
		var/list/by_source = out_bucket[source]
		for(var/path in by_source)
			paths |= path
	for(var/path in outstanding)
		paths |= path

	var/list/rows = list()
	var/list/by_name = list()
	var/total_in = 0
	var/total_out = 0
	var/list/column_totals = list()
	for(var/path in paths)
		var/list/cells = list()
		var/row_in = 0
		var/row_out = 0
		for(var/list/col in GLOB.material_flow_columns)
			var/is_inflow = (col["dir"] == MATERIAL_FLOW_IN)
			var/list/dir_bucket = is_inflow ? in_bucket : out_bucket
			var/list/by_source = dir_bucket ? dir_bucket[col["label"]] : null
			var/amount = by_source ? (by_source[path] || 0) : 0
			if(amount <= 0)
				continue
			var/code = col["code"]
			cells[code] = amount
			column_totals[code] = (column_totals[code] || 0) + amount
			if(is_inflow)
				row_in += amount
			else
				row_out += amount
		var/open_demand = outstanding[path] || 0
		if(row_in <= 0 && row_out <= 0 && open_demand <= 0)
			continue
		total_in += row_in
		total_out += row_out
		var/row_name = material_flow_name(path)
		var/list/row = by_name[row_name]
		if(!row)
			row = list("name" = row_name, "cat" = material_flow_category(path), "cells" = list(), "in" = 0, "out" = 0, "open" = 0)
			by_name[row_name] = row
		var/list/row_cells = row["cells"]
		for(var/code in cells)
			row_cells[code] = (row_cells[code] || 0) + cells[code]
		row["in"] += row_in
		row["out"] += row_out
		row["open"] += open_demand
	for(var/row_name in by_name)
		var/list/row = by_name[row_name]
		row["net"] = row["in"] - row["out"]
		rows += list(row)
	if(length(rows))
		sortTim(rows, GLOBAL_PROC_REF(cmp_material_row_flow_desc))

	var/total_open = 0
	for(var/path in outstanding)
		total_open += outstanding[path]
	var/total_mammons = 0
	for(var/source in GLOB.commission_mammons_paid)
		total_mammons += GLOB.commission_mammons_paid[source]

	return list(
		"columns" = GLOB.material_flow_columns,
		"categories" = GLOB.material_flow_categories,
		"rows" = rows,
		"column_totals" = column_totals,
		"total_in" = total_in,
		"total_out" = total_out,
		"total_net" = total_in - total_out,
		"total_open" = total_open,
		"total_mammons" = total_mammons,
		"scrap_value" = GLOB.azure_round_stats[STATS_SCRAP_MAMMONS_PAID] || 0,
	)

/datum/chronicle/proc/build_treasury_snapshot()
	var/list/poll = list(
		"total" = GLOB.azure_round_stats[STATS_POLL_LEVY_COLLECTED] || 0,
		"noble" = GLOB.azure_round_stats[STATS_POLL_LEVY_NOBLE] || 0,
		"clergy" = GLOB.azure_round_stats[STATS_POLL_LEVY_CLERGY] || 0,
		"inquisition" = GLOB.azure_round_stats[STATS_POLL_LEVY_INQUISITION] || 0,
		"courtier" = GLOB.azure_round_stats[STATS_POLL_LEVY_COURTIER] || 0,
		"garrison" = GLOB.azure_round_stats[STATS_POLL_LEVY_GARRISON] || 0,
		"guilds" = GLOB.azure_round_stats[STATS_POLL_LEVY_GUILDS] || 0,
		"merchant" = GLOB.azure_round_stats[STATS_POLL_LEVY_MERCHANT] || 0,
		"burgher" = GLOB.azure_round_stats[STATS_POLL_LEVY_BURGHER] || 0,
		"scholar" = GLOB.azure_round_stats[STATS_POLL_LEVY_SCHOLAR] || 0,
		"adventurer" = GLOB.azure_round_stats[STATS_POLL_LEVY_ADVENTURER] || 0,
		"mercenary" = GLOB.azure_round_stats[STATS_POLL_LEVY_MERCENARY] || 0,
		"peasant" = GLOB.azure_round_stats[STATS_POLL_LEVY_PEASANT] || 0,
		"levies" = GLOB.azure_round_stats[STATS_POLL_LEVIES_ENACTED] || 0,
		"arrears" = GLOB.azure_round_stats[STATS_POLL_LEVY_ARREARS] || 0,
		"forgiven" = GLOB.azure_round_stats[STATS_POLL_LEVY_ARREARS_FORGIVEN] || 0,
		"recovered" = GLOB.azure_round_stats[STATS_POLL_LEVY_ARREARS_RECOVERED] || 0,
	)
	var/contract_levy = GLOB.azure_round_stats[STATS_REVENUE_CONTRACT_LEVY] || 0
	var/headeater_levy = GLOB.azure_round_stats[STATS_REVENUE_HEADEATER_LEVY] || 0
	var/import_tariff = GLOB.azure_round_stats[STATS_REVENUE_IMPORT_TARIFF] || 0
	var/export_duty = GLOB.azure_round_stats[STATS_REVENUE_EXPORT_DUTY] || 0
	var/recovered_spoils = GLOB.azure_round_stats[STATS_REVENUE_RECOVERED_SPOILS] || 0
	var/royal_taxes_total = GLOB.azure_round_stats[STATS_TAXES_COLLECTED] || 0
	var/other_fees = round(max(0, royal_taxes_total - (contract_levy + headeater_levy + import_tariff + export_duty + recovered_spoils)), 0.01)
	var/list/royal = list(
		"total" = royal_taxes_total,
		"contract_levy" = contract_levy,
		"headeater_levy" = headeater_levy,
		"import_tariff" = import_tariff,
		"export_duty" = export_duty,
		"recovered_spoils" = recovered_spoils,
		"other_fees" = other_fees,
	)
	var/exempt_contract = GLOB.azure_round_stats[STATS_EXEMPTED_CONTRACT_LEVY] || 0
	var/exempt_headeater = GLOB.azure_round_stats[STATS_EXEMPTED_HEADEATER_LEVY] || 0
	var/exempt_import = GLOB.azure_round_stats[STATS_EXEMPTED_IMPORT_TARIFF] || 0
	var/exempt_export = GLOB.azure_round_stats[STATS_EXEMPTED_EXPORT_DUTY] || 0
	var/exempt_fine = GLOB.azure_round_stats[STATS_EXEMPTED_FINE] || 0
	var/exempt_poll = GLOB.azure_round_stats[STATS_EXEMPTED_POLL_LEVY] || 0
	var/exempt_total = exempt_contract + exempt_headeater + exempt_import + exempt_export + exempt_fine + exempt_poll
	var/list/exempt = list(
		"total" = exempt_total,
		"contract" = exempt_contract,
		"headeater" = exempt_headeater,
		"import" = exempt_import,
		"export" = exempt_export,
		"fines" = exempt_fine,
		"poll_levy" = exempt_poll,
	)
	var/list/standing = list(
		"revenue" = GLOB.azure_round_stats[STATS_STANDING_ORDER_REVENUE] || 0,
		"fulfilled" = GLOB.azure_round_stats[STATS_STANDING_ORDERS_FULFILLED] || 0,
		"expired" = GLOB.azure_round_stats[STATS_STANDING_ORDERS_EXPIRED] || 0,
		"petitioned" = GLOB.azure_round_stats[STATS_STANDING_ORDERS_PETITIONED] || 0,
		"petition_pledge_spent" = GLOB.azure_round_stats[STATS_PETITION_PLEDGE_SPENT] || 0,
	)
	var/itemised_revenue = (GLOB.azure_round_stats[STATS_RURAL_TAXES_COLLECTED] || 0) + royal_taxes_total + (GLOB.azure_round_stats[STATS_FINES_INCOME] || 0) + poll["total"] + (GLOB.azure_round_stats[STATS_STOCKPILE_REVENUE] || 0) + standing["revenue"]
	var/total_revenue = SStreasury.purse_inflow_total
	var/total_expenses = SStreasury.purse_outflow_total
	var/attributed_expenses = total_treasury_expenses()
	var/taxable_activity = royal_taxes_total + (GLOB.azure_round_stats[STATS_TAXES_EVADED] || 0)
	var/effective_tax_rate = taxable_activity > 0 ? round((royal_taxes_total / taxable_activity) * 100, 0.1) : null
	var/all_revenue_streams = royal_taxes_total + (GLOB.azure_round_stats[STATS_FINES_INCOME] || 0) + poll["total"] + exempt_total
	var/exemption_share = all_revenue_streams > 0 ? round((exempt_total / all_revenue_streams) * 100, 0.1) : null
	return list(
		"starting" = GLOB.azure_round_stats[STATS_STARTING_TREASURY] || 0,
		"rural_taxes" = GLOB.azure_round_stats[STATS_RURAL_TAXES_COLLECTED] || 0,
		"poll" = poll,
		"royal" = royal,
		"exempt" = exempt,
		"fines_income" = GLOB.azure_round_stats[STATS_FINES_INCOME] || 0,
		"stockpile_revenue" = GLOB.azure_round_stats[STATS_STOCKPILE_REVENUE] || 0,
		"stockpile_direct_imports" = GLOB.azure_round_stats[STATS_STOCKPILE_DIRECT_IMPORTS] || 0,
		"standing" = standing,
		"shortages_ended" = GLOB.azure_round_stats[STATS_SHORTAGES_ENDED] || 0,
		"banditry_owed" = round(GLOB.azure_round_stats[STATS_BANDITRY_DEBT_OUTSTANDING] || 0, 0.01),
		"banditry_hoard" = round(GLOB.azure_round_stats[STATS_BANDITRY_HOARD_OUTSTANDING] || 0, 0.01),
		"treasury_debt_repaid" = GLOB.azure_round_stats[STATS_TREASURY_DEBT_REPAID] || 0,
		"treasury_debt_owed" = GLOB.azure_round_stats[STATS_TREASURY_DEBT_OUTSTANDING] || 0,
		"bankruptcy_count" = GLOB.azure_round_stats[STATS_BANKRUPTCY_DECLARED] || 0,
		"arrears_count" = GLOB.azure_round_stats[STATS_ARREARS_DECLARED] || 0,
		"forfeiture_amount" = GLOB.azure_round_stats[STATS_FORFEITURE_AMOUNT] || 0,
		"forfeiture_count" = GLOB.azure_round_stats[STATS_FORFEITURE_COUNT] || 0,
		"total_revenue" = total_revenue,
		"total_expenses" = total_expenses,
		"other_income" = round(max(0, total_revenue - itemised_revenue), 0.01),
		"unattributed_expenses" = round(max(0, total_expenses - attributed_expenses), 0.01),
		"net_treasury" = round(total_revenue - total_expenses, 0.01),
		"foreign_trade_volume" = (GLOB.azure_round_stats[STATS_TRADE_VALUE_EXPORTED] || 0) + (GLOB.azure_round_stats[STATS_TRADE_VALUE_EXPORTED_BM] || 0) + (GLOB.azure_round_stats[STATS_TRADE_VALUE_IMPORTED] || 0),
		"effective_tax_rate" = effective_tax_rate,
		"exemption_share" = exemption_share,
		"taxes_evaded" = GLOB.azure_round_stats[STATS_TAXES_EVADED] || 0,
	)

/datum/chronicle/proc/build_economy_snapshot()
	var/trade_exported_real = GLOB.azure_round_stats[STATS_TRADE_VALUE_EXPORTED] || 0
	var/trade_exported_bm = GLOB.azure_round_stats[STATS_TRADE_VALUE_EXPORTED_BM] || 0
	return list(
		"mammons_held" = GLOB.azure_round_stats[STATS_MAMMONS_HELD] || 0,
		"mammons_deposited" = GLOB.azure_round_stats[STATS_MAMMONS_DEPOSITED] || 0,
		"mammons_withdrawn" = GLOB.azure_round_stats[STATS_MAMMONS_WITHDRAWN] || 0,
		"noble_income" = GLOB.azure_round_stats[STATS_NOBLE_INCOME_TOTAL] || 0,
		"bathmatron_vault" = GLOB.azure_round_stats[STATS_BATHMATRON_VAULT_TOTAL_REVENUE] || 0,
		"sold_to_stockpile" = round(GLOB.azure_round_stats[STATS_STOCKPILE_EXPANSES] || 0, 0.01),
		"taxes_evaded" = GLOB.azure_round_stats[STATS_TAXES_EVADED] || 0,
		"trade_exported_real" = trade_exported_real,
		"trade_exported_bm" = trade_exported_bm,
		"trade_exported_total" = trade_exported_real + trade_exported_bm,
		"trade_imported" = GLOB.azure_round_stats[STATS_TRADE_VALUE_IMPORTED] || 0,
		"merchant_levy_collected" = SSmerchant_trade ? SSmerchant_trade.merchant_levy_collected : 0,
		"merchant_levy_taxed" = SSmerchant_trade ? SSmerchant_trade.merchant_levy_taxed : 0,
		"gnome_margin" = SSmerchant_trade ? SSmerchant_trade.gnome_margin_collected : 0,
		"favor_from_sendoffs" = SSmerchant_trade ? SSmerchant_trade.favor_from_sendoffs : 0,
		"favor_from_navigator" = SSmerchant_trade ? SSmerchant_trade.favor_from_navigator : 0,
		"favor_from_goldface" = SSmerchant_trade ? SSmerchant_trade.favor_from_goldface : 0,
		"favor_from_silverface" = SSmerchant_trade ? SSmerchant_trade.favor_from_silverface : 0,
		"favor_penalties" = SSmerchant_trade ? SSmerchant_trade.favor_penalties : 0,
		"favor_high" = SSmerchant_trade ? SSmerchant_trade.merchant_favor_high : 0,
		"goldface" = GLOB.azure_round_stats[STATS_GOLDFACE_VALUE_SPENT] || 0,
		"silverface" = GLOB.azure_round_stats[STATS_SILVERFACE_VALUE_SPENT] || 0,
		"copperface" = GLOB.azure_round_stats[STATS_COPPERFACE_VALUE_SPENT] || 0,
		"purity" = GLOB.azure_round_stats[STATS_PURITY_VALUE_SPENT] || 0,
		"peddler" = GLOB.azure_round_stats[STATS_PEDDLER_REVENUE] || 0,
	)

/datum/chronicle/proc/build_ventures_snapshot()
	var/list/dungeon_rows = list()
	for(var/datum/dungeon/dungeon as anything in SSdungeons.dungeons)
		if(!dungeon.boss_spawn && !dungeon.clear_count)
			continue
		dungeon_rows += list(list(
			"name" = dungeon.name,
			"region" = dungeon.threat_region,
			"clears" = dungeon.clear_count,
		))
	return list(
		"orders_taken" = GLOB.azure_round_stats[STATS_SMUGGLING_ORDERS_TAKEN] || 0,
		"orders_delivered" = GLOB.azure_round_stats[STATS_SMUGGLING_ORDERS_DELIVERED] || 0,
		"orders_seized" = GLOB.azure_round_stats[STATS_SMUGGLING_ORDERS_SEIZED] || 0,
		"orders_failed" = GLOB.azure_round_stats[STATS_SMUGGLING_ORDERS_FAILED] || 0,
		"paid_to_carriers" = GLOB.azure_round_stats[STATS_SMUGGLING_PAID_TO_CARRIERS] || 0,
		"paid_to_bathhouse" = GLOB.azure_round_stats[STATS_SMUGGLING_PAID_TO_BATHHOUSE] || 0,
		"paid_for_seizures" = GLOB.azure_round_stats[STATS_SMUGGLING_PAID_FOR_SEIZURES] || 0,
		"deposits_lost" = GLOB.azure_round_stats[STATS_SMUGGLING_DEPOSITS_LOST] || 0,
		"bathhouse_vault_income" = GLOB.azure_round_stats[STATS_BATHMATRON_VAULT_TOTAL_REVENUE] || 0,
		"bathhouse_vault_tithe" = GLOB.azure_round_stats[STATS_BATHHOUSE_VAULT_TITHE] || 0,
		"bathhouse_vault_artifacts" = length(get_vault_artifacts("bathhouse")),
		"keep_vault_income" = GLOB.azure_round_stats[STATS_KEEP_VAULT_TOTAL_REVENUE] || 0,
		"keep_vault_artifacts" = length(get_vault_artifacts("crown")),
		"artifacts_shipped" = GLOB.azure_round_stats[STATS_ARTIFACTS_SHIPPED] || 0,
		"artifact_revenue" = GLOB.azure_round_stats[STATS_ARTIFACT_SHIPMENT_REVENUE] || 0,
		"artifact_favor" = GLOB.azure_round_stats[STATS_ARTIFACT_SHIPMENT_FAVOR] || 0,
		"dungeons_cleared" = GLOB.azure_round_stats[STATS_DUNGEONS_CLEARED] || 0,
		"challenges_taken" = GLOB.azure_round_stats[STATS_DUNGEON_CHALLENGES_TAKEN] || 0,
		"challenges_won" = GLOB.azure_round_stats[STATS_DUNGEON_CHALLENGES_WON] || 0,
		"valuables_value" = GLOB.azure_round_stats[STATS_DUNGEON_VALUABLES_VALUE] || 0,
		"threat_bands" = GLOB.azure_round_stats[STATS_DUNGEON_THREAT_BANDS] || 0,
		"blockades_fired" = GLOB.azure_round_stats[STATS_BLOCKADES_FIRED] || 0,
		"blockades_cleared" = GLOB.azure_round_stats[STATS_BLOCKADES_CLEARED] || 0,
		"dungeons" = dungeon_rows,
	)

/datum/chronicle/proc/build_ship_activity_snapshot()
	var/list/realms = list()
	var/total_hails = 0
	if(SSmerchant_trade)
		for(var/realm_id in SSmerchant_trade.hails_by_realm)
			total_hails += SSmerchant_trade.hails_by_realm[realm_id]
		for(var/realm_id in SSmerchant_trade.realms)
			var/datum/foreign_realm/realm = SSmerchant_trade.realms[realm_id]
			var/realm_name = realm ? realm.name : realm_id
			var/hails = SSmerchant_trade.hails_by_realm[realm_id] || 0
			var/list/durations = SSmerchant_trade.dock_durations_by_realm[realm_id]
			var/avg_min = null
			if(LAZYLEN(durations))
				var/total_ds = 0
				for(var/d in durations)
					total_ds += d
				avg_min = round((total_ds / length(durations)) / 600, 0.1)
			var/favor = SSmerchant_trade.favor_earned_by_realm[realm_id] || 0
			realms += list(list(
				"name" = realm_name,
				"hails" = hails,
				"avg_dock_min" = avg_min,
				"favor_earned" = favor,
			))
	sortTim(realms, GLOBAL_PROC_REF(cmp_realm_hails_desc))
	return list(
		"realms" = realms,
		"total_hails" = total_hails,
	)

/datum/chronicle/proc/build_navigator_bucket_snapshot()
	var/list/real = list()
	var/list/bm = list()
	if(SSmerchant_trade)
		for(var/bucket in SSmerchant_trade.pool_capacity)
			real += list(list(
				"name" = bucket,
				"sold" = SSmerchant_trade.lifetime_pool_credited[bucket] || 0,
				"relieved" = SSmerchant_trade.lifetime_pool_relieved[bucket] || 0,
			))
		for(var/bucket in SSmerchant_trade.bm_pool_capacity)
			bm += list(list(
				"name" = bucket,
				"sold" = SSmerchant_trade.lifetime_bm_pool_credited[bucket] || 0,
			))
	return list(
		"real" = real,
		"black_market" = bm,
	)

/datum/chronicle/proc/build_contracts_snapshot()
	return list(
		"generated_total" = GLOB.azure_round_stats[STATS_CONTRACTS_GENERATED] || 0,
		"generated_pool" = GLOB.azure_round_stats[STATS_CONTRACTS_GENERATED_POOL] || 0,
		"generated_rumor" = GLOB.azure_round_stats[STATS_CONTRACTS_GENERATED_RUMOR] || 0,
		"generated_defense" = GLOB.azure_round_stats[STATS_CONTRACTS_GENERATED_DEFENSE] || 0,
		"taken_total" = GLOB.azure_round_stats[STATS_CONTRACTS_TAKEN] || 0,
		"taken_pool" = GLOB.azure_round_stats[STATS_CONTRACTS_TAKEN_POOL] || 0,
		"taken_rumor" = GLOB.azure_round_stats[STATS_CONTRACTS_TAKEN_RUMOR] || 0,
		"taken_defense" = GLOB.azure_round_stats[STATS_CONTRACTS_TAKEN_DEFENSE] || 0,
		"completed_total" = GLOB.azure_round_stats[STATS_CONTRACTS_COMPLETED] || 0,
		"completed_pool" = GLOB.azure_round_stats[STATS_CONTRACTS_COMPLETED_POOL] || 0,
		"completed_rumor" = GLOB.azure_round_stats[STATS_CONTRACTS_COMPLETED_RUMOR] || 0,
		"completed_defense" = GLOB.azure_round_stats[STATS_CONTRACTS_COMPLETED_DEFENSE] || 0,
		"abandoned" = GLOB.azure_round_stats[STATS_CONTRACTS_ABANDONED] || 0,
		"rerolled" = GLOB.azure_round_stats[STATS_CONTRACTS_REROLLED] || 0,
		"lapse_refunded" = GLOB.azure_round_stats[STATS_CONTRACTS_LAPSE_REFUNDED] || 0,
		"withdrawn" = GLOB.azure_round_stats[STATS_CONTRACTS_WITHDRAWN] || 0,
		"mammons_paid" = GLOB.azure_round_stats[STATS_CONTRACT_MAMMONS_PAID] || 0,
		"mammons_taxed" = GLOB.azure_round_stats[STATS_CONTRACT_MAMMONS_TAXED] || 0,
		"mammons_forfeited" = GLOB.azure_round_stats[STATS_CONTRACT_MAMMONS_FORFEITED] || 0,
		"mammons_refunded" = GLOB.azure_round_stats[STATS_CONTRACT_MAMMONS_REFUNDED] || 0,
		"guild_cut" = GLOB.azure_round_stats[STATS_CONTRACT_MAMMONS_GUILD_CUT] || 0,
		"lapsed_pool" = GLOB.azure_round_stats[STATS_CONTRACTS_LAPSED_POOL] || 0,
		"lapsed_rumor" = GLOB.azure_round_stats[STATS_CONTRACTS_LAPSED_RUMOR] || 0,
		"lapsed_defense" = GLOB.azure_round_stats[STATS_CONTRACTS_LAPSED_DEFENSE] || 0,
		"players_total" = count_all_contract_signers(),
		"participants_total" = count_all_contract_participants(),
		"joined_total" = count_round_joined_players(),
		"connected_total" = count_round_connected_players(),
		"types" = build_contract_axis_rows(CONTRACT_AXIS_TYPE, GLOB.quest_prototypes),
		"regions" = build_contract_axis_rows(CONTRACT_AXIS_REGION, contract_region_order()),
		"groups" = build_contract_axis_rows(CONTRACT_AXIS_GROUP, contract_group_order()),
	)

/datum/chronicle/proc/build_contract_axis_rows(axis, list/keys)
	var/list/rows = list()
	for(var/key in keys)
		rows += list(list(
			"name" = key,
			"posted" = get_contract_stat(axis, key, CONTRACT_STAT_POSTED),
			"taken" = get_contract_stat(axis, key, CONTRACT_STAT_TAKEN),
			"lapsed" = get_contract_stat(axis, key, CONTRACT_STAT_LAPSED),
			"players" = count_contract_signers(axis, key),
			"participants" = axis == CONTRACT_AXIS_TYPE ? count_contract_participants(key) : 0,
			"completed" = get_contract_stat(axis, key, CONTRACT_STAT_COMPLETED),
			"failed" = get_contract_stat(axis, key, CONTRACT_STAT_FAILED),
			"abandoned" = get_contract_stat(axis, key, CONTRACT_STAT_ABANDONED),
			"withdrawn" = get_contract_stat(axis, key, CONTRACT_STAT_WITHDRAWN),
			"paid" = get_contract_stat(axis, key, CONTRACT_STAT_PAID),
			"wait_ds" = get_contract_stat(axis, key, CONTRACT_STAT_WAIT_DS),
			"run_ds" = get_contract_stat(axis, key, CONTRACT_STAT_RUN_DS),
			"party" = get_contract_stat(axis, key, CONTRACT_STAT_PARTY),
			"deaths" = get_contract_stat(axis, key, CONTRACT_STAT_DEATHS),
		))
	return rows

/datum/chronicle/proc/build_royal_favors_snapshot()
	var/pledge_gen = GLOB.azure_round_stats[STATS_PLEDGE_GENERATED] || 0
	var/pledge_con = GLOB.azure_round_stats[STATS_PLEDGE_CONSUMED] || 0
	var/rumor_gen = GLOB.azure_round_stats[STATS_RUMOR_POINTS_GENERATED] || 0
	var/rumor_con = GLOB.azure_round_stats[STATS_RUMOR_POINTS_CONSUMED] || 0
	return list(
		"pledge_generated" = pledge_gen,
		"pledge_consumed" = pledge_con,
		"pledge_unused" = max(0, pledge_gen - pledge_con),
		"rumor_generated" = round(rumor_gen, 1),
		"rumor_consumed" = round(rumor_con, 1),
		"rumor_unused" = round(max(0, rumor_gen - rumor_con), 1),
	)
