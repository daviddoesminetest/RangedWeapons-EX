-------
-- craft
-------
local crMats = RWeapons_ex.global_craft_materials
RWeapons_ex.crafts_data["PWRguns"] = {{name="Main",icon="rw_ex_powerguns:power_blaster",crafts={}}}


core.register_node("rw_ex_powerguns:pwr_station", {
	description = ("Powergun Crafting Station\n"..core.colorize("#aaffaa","Used for crafting power guns")..""),
	tiles = {
		"rangedweapons_pwr_station_top.png", "rangedweapons_generator_bottom.png",
		"rangedweapons_pwr_station_side.png", "rangedweapons_pwr_station_side.png",
		"rangedweapons_pwr_station_side.png", "rangedweapons_pwr_station_front.png"
	},
	paramtype2 = "facedir",
	light_source = 4,
	groups = {oddly_breakable_by_hand=2},
	legacy_facedir_simple = true,
	is_ground_content = false,
	sounds = RWeapons_ex.sounds.stone(),
	on_rightclick = function(pos, node, clicker, itemstack, pointed_thing)
		local name = clicker:get_player_name()
		RWeapons_ex.formsData[name] = {ctg_index = 1,craft_index=0,CraftScrollIDX=0,CraftsName="PWRguns"}
		--core.show_formspec(name,"rw_ex_realguns:craft_categories", RWeapons_ex.CtgForm("RealGuns",0))
		core.show_formspec(name,"rw_ex_realguns:craft_menu", RWeapons_ex.craftBGform..""..RWeapons_ex.MakeFormOptions(clicker,0))
	end,
})

core.register_craft({
	output = "rw_ex_powerguns:pwr_station",
	recipe = {
		{crMats.goldBlock,crMats.meseBlock,crMats.goldBlock},
		{crMats.stainlessSteel,crMats.diamondBlock,crMats.stainlessSteel},
		{crMats.stainlessSteel,crMats.copperBlock,crMats.stainlessSteel},
	}
})
-------
-- charger
-------

local invBarBG = RWeapons_ex.settings.invBarBG or ""
local invSlots = RWeapons_ex.settings.InvLenght or 8
local invMove = RWeapons_ex.settings.invMove or 0.25
	if core.get_modpath("mcl_core") then
		invSlots = 9
		invMove = 0.125
		invBarBG = 
			"image[0.125,3.5;11,1;rangedweapons_generator_invBar.png]"..
			"image[0.125,5.0;11,1;rangedweapons_generator_invBar.png]"..
			"image[0.125,6.25;11,1;rangedweapons_generator_invBar.png]"..
			"image[0.125,7.5;11,1;rangedweapons_generator_invBar.png]"
	end

local function can_dig(pos, player)
	local meta = core.get_meta(pos)
	local inv = meta:get_inventory()
	return inv:is_empty("input")
end
local function swap_node(pos, name)
	local node = core.get_node(pos)
	if node.name == name then
		return
	end
	node.name = name
	core.swap_node(pos, node)
end

function RWeapons_ex.charger_form(isActive)
	return "formspec_version[2]"..
		"size["..(invSlots+2.25)..",8.75]"..
		"image["..((invSlots/2)-0.375)..",0.25;3,3;"..(isActive and "rangedweapons_generator_img_on.png" or "rangedweapons_generator_img_off.png").."]"..
		invBarBG..
		"list[context;input;"..((invSlots/2)+0.625)..",1.25;1,1;]"..
		"list[current_player;main;"..invMove..",3.5;"..invSlots..",1;]"..
		"list[current_player;main;"..invMove..",5.0;"..invSlots..",3;"..invSlots.."]"..
		"listring[context;input]"..
		"listring[current_player;main]"
end


local function allow_metadata_inventory_put(pos, listname, index, stack, player)
	if core.is_protected(pos, player:get_player_name()) then
		return 0
	end
		local regItem = core.registered_items[stack:get_name()]
		if regItem and regItem.AmmoCaps and regItem.AmmoCaps.capacity and regItem.groups and regItem.groups.battery then
			return 1
		else
			return 0
		end
end
local function allow_metadata_inventory_move(pos, from_list, from_index, to_list, to_index, count, player)
	local meta = core.get_meta(pos)
	local inv = meta:get_inventory()
	local stack = inv:get_stack(from_list, from_index)
	return allow_metadata_inventory_put(pos, to_list, to_index, stack, player)
end
local function allow_metadata_inventory_take(pos, listname, index, stack, player)
	if core.is_protected(pos, player:get_player_name()) then
		return 0
	end
	return stack:get_count()
end


local function charger_node_timer(pos, elapsed)
	local meta = core.get_meta(pos)
	local inv = meta:get_inventory()
	local OPs = math.floor(elapsed/5)
		local itemstack = inv:get_stack("input",1)
			local stopped = true
			local regItem = core.registered_items[itemstack:get_name()]
			if regItem and regItem.AmmoCaps and regItem.AmmoCaps.capacity and regItem.groups and regItem.groups.battery then
				local iMeta = itemstack:get_meta()
				local currCap = iMeta:get_int("ammo_cap")
				local maxCap = regItem.AmmoCaps.capacity
				currCap = currCap + (2*OPs)
					if currCap >= maxCap then currCap=maxCap 
						swap_node(pos, "rw_ex_powerguns:charger_done")
						meta:set_string("formspec", RWeapons_ex.charger_form(false))
					else stopped = false 
					end 
				iMeta:set_int("ammo_cap",currCap)
				
				itemstack = RWeapons_ex.CreateAmmoContainerDesc(itemstack)
				inv:set_stack("input",1,itemstack)
			end
		if stopped == false then core.get_node_timer(pos):start(5.0) end
end	

core.register_node("rw_ex_powerguns:charger", {
	description = ("Powergun Battery Charger\n"..core.colorize("#aaffaa","Insert a Power Gun battery to charge it.\nRecharges 2 power units every 5 seconds.")..""),
	tiles = {
		"rangedweapons_generator_top.png", "rangedweapons_generator_bottom.png",
		"rangedweapons_generator_side.png", "rangedweapons_generator_side.png",
		"rangedweapons_generator_side.png", "rangedweapons_generator_front_empty.png"
	},
	short_description = "Powergun Battery Charger",
	extra_desc = core.colorize("#aaffaa","Insert a Power Gun battery to charge it.\nRecharges 2 power units every 5 seconds."),
	paramtype2 = "facedir",
	groups = {oddly_breakable_by_hand=3},
	legacy_facedir_simple = true,
	is_ground_content = false,
	sounds = RWeapons_ex.sounds.stone(),

	can_dig = can_dig,
	on_timer = charger_node_timer,
	on_construct = function(pos)
		local meta = core.get_meta(pos)
		local inv = meta:get_inventory()
		inv:set_size("input", 1)
		meta:set_string("formspec", RWeapons_ex.charger_form(false))
		charger_node_timer(pos, 0)
	end, 
	on_metadata_inventory_move = function(pos)
		core.get_node_timer(pos):start(5.0)
	end,
	on_metadata_inventory_put = function(pos)
		local meta = core.get_meta(pos)
		local inv = meta:get_inventory()
		local itemstack = inv:get_stack("input",1)
			local regItem = core.registered_items[itemstack:get_name()]
			if regItem and regItem.AmmoCaps and regItem.AmmoCaps.capacity and regItem.groups and regItem.groups.battery then
				meta:set_string("formspec", RWeapons_ex.charger_form(true))
				swap_node(pos, "rw_ex_powerguns:charger_active")
				core.get_node_timer(pos):start(5.0)
			end
	end,
	on_metadata_inventory_take = function(pos)
		core.get_node_timer(pos):stop()
		local meta = core.get_meta(pos)
		meta:set_string("formspec", RWeapons_ex.charger_form(false))
	end,
	on_blast = function(pos)
		local inv = core.get_meta(pos):get_inventory()
		local drops = {}
		local stack = inv:get_stack("input",1)
		if stack:get_count() > 0 then
			drops[1] = stack:to_table()
		end
		drops[2] = "rw_ex_powerguns:furnace"
		core.remove_node(pos)
		return drops
	end,
	allow_metadata_inventory_put = allow_metadata_inventory_put,
	allow_metadata_inventory_move = allow_metadata_inventory_move,
	allow_metadata_inventory_take = allow_metadata_inventory_take,
})

core.register_node("rw_ex_powerguns:charger_active", {
	description = ("Powergun Battery Charger"),
	tiles = {
		"rangedweapons_generator_top_active.png", "rangedweapons_generator_bottom.png",
		"rangedweapons_generator_side.png", "rangedweapons_generator_side.png",
		"rangedweapons_generator_side.png", "rangedweapons_generator_front_charging.png"
	},
	paramtype2 = "facedir",
	light_source = 8,
	drop = "rw_ex_powerguns:charger",
	groups = {oddly_breakable_by_hand=2, not_in_creative_inventory=1},
	legacy_facedir_simple = true,
	is_ground_content = false,
	sounds = RWeapons_ex.sounds.stone(),
	on_timer = charger_node_timer,
	can_dig = can_dig,
	on_metadata_inventory_take = function(pos)
		core.get_node_timer(pos):stop()
		swap_node(pos, "rw_ex_powerguns:charger")
		local meta = core.get_meta(pos)
		meta:set_string("formspec", RWeapons_ex.charger_form(false))
	end,
	allow_metadata_inventory_put = allow_metadata_inventory_put,
	allow_metadata_inventory_move = allow_metadata_inventory_move,
	allow_metadata_inventory_take = allow_metadata_inventory_take,
})
core.register_node("rw_ex_powerguns:charger_done", {
	description = ("Powergun Battery Charger"),
	tiles = {
		"rangedweapons_generator_top_active.png", "rangedweapons_generator_bottom.png",
		"rangedweapons_generator_side.png", "rangedweapons_generator_side.png",
		"rangedweapons_generator_side.png", "rangedweapons_generator_front_charged.png"
	},
	paramtype2 = "facedir",
	light_source = 12,
	drop = "rw_ex_powerguns:charger",
	groups = {oddly_breakable_by_hand=2, not_in_creative_inventory=1},
	legacy_facedir_simple = true,
	is_ground_content = false,
	sounds = RWeapons_ex.sounds.stone(),
	on_timer = charger_node_timer,
	can_dig = can_dig,
	on_metadata_inventory_take = function(pos)
		core.get_node_timer(pos):stop()
		swap_node(pos, "rw_ex_powerguns:charger")
	end,
	allow_metadata_inventory_put = allow_metadata_inventory_put,
	allow_metadata_inventory_move = allow_metadata_inventory_move,
	allow_metadata_inventory_take = allow_metadata_inventory_take,
})
table.insert(RWeapons_ex.crafts_data["PWRguns"][1].crafts,
{item="rw_ex_powerguns:charger",recipe={
	{crMats.stainlessSteel,24},{crMats.gold,24},{crMats.uranium,2},{crMats.diamond,8}} 
})