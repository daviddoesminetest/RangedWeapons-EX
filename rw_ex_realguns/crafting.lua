


RWeapons_ex.crafts_data["RealGunss"] = {
{name="Pistols",icon="rw_ex_realguns:beretta",crafts={
	{item="rw_ex_realguns:beretta",recipe={{"group:wood",8},{"default:diamond",2},{"default:steel_ingot",8},{"default:diamond",2},{"default:steel_ingot",8},{"default:diamond",2} } },
	{item="rw_ex_realguns:deagle",recipe={{"group:wood",3},{"default:steel_ingot",6},{"default:diamond",3}} },

	{item="rw_ex_realguns:beretta",recipe={{"default:steel_ingot",8},{"default:diamond",2}} },
	{item="rw_ex_realguns:glock",recipe={{"default:tin_ingot",6},{"default:diamond",3}} },

	{item="rw_ex_realguns:beretta",recipe={{"default:steel_ingot",8},{"default:diamond",2}} },
	{item="rw_ex_realguns:glock",recipe={{"default:tin_ingot",6},{"default:diamond",3}} },

	{item="rw_ex_realguns:beretta",recipe={{"default:steel_ingot",8},{"default:diamond",2}} },
	{item="rw_ex_realguns:glock",recipe={{"default:tin_ingot",6},{"default:diamond",3}} },

	{item="rw_ex_realguns:tmp",recipe={{"default:steel_ingot",8},{"default:diamond",2}} },
	{item="rw_ex_realguns:uzi",recipe={{"default:tin_ingot",6},{"default:diamond",3}} },

	{item="rw_ex_realguns:p90",recipe={{"default:steel_ingot",8},{"default:diamond",2}} },
	{item="rw_ex_realguns:makarov",recipe={{"default:tin_ingot",6},{"default:diamond",3}} },
	}},
{name="SMGs",icon="rw_ex_realguns:uzi",crafts={
	{item="rw_ex_realguns:beretta",recipe={{"default:steel_ingot",8},{"default:diamond",2}} },
	{item="rw_ex_realguns:glock",recipe={{"default:tin_ingot",6},{"default:diamond",3}} },
	}},
{name="Shotguns",icon="rw_ex_realguns:remington",crafts={
	{item="rw_ex_realguns:tmp",recipe={{"default:steel_ingot",8},{"default:diamond",2}} },
	{item="rw_ex_realguns:p90",recipe={{"default:tin_ingot",6},{"default:diamond",3}} },
	}},
}


RWeapons_ex.crafts_data["RealGuns"] = {}
local crMats = RWeapons_ex.global_craft_materials


core.register_node("rw_ex_realguns:gun_bench", {
	description = ("Glockbench"),
	tiles = {"gunbench_texture.png"},
	drawtype = "mesh",
	use_texture_alpha = "clip",
	mesh = "gunbench.obj",
	groups = {choppy = 2, oddly_breakable_by_hand = 1, flammable = 2},
	sounds = RWeapons_ex.sounds.wood(),
	paramtype2 = "facedir",
	paramtype = "light",
	node_box = {
		type = "fixed",
		fixed = {
			{-1.0, 0.25, -0.5, 1.0, 0.5, 0.5},
			{-1.0, -0.5, -0.5, -0.75, 0.25, -0.25},
			{0.75, -0.5, -0.5, 1.0, 0.25, -0.25},
			{-1.0, -0.5, 0.375, 1.0, 1.5, 0.5},
			{-1.0, 1.375, 0.0, 1.0, 1.5, 0.5},
		},
	},
	selection_box = {
		type = "fixed",
		fixed = {
			{-1.0, 0.25, -0.5, 1.0, 0.5, 0.5},
			{-1.0, -0.5, -0.5, -0.75, 0.25, -0.25},
			{0.75, -0.5, -0.5, 1.0, 0.25, -0.25},
			{-1.0, -0.5, 0.375, 1.0, 1.5, 0.5},
			{-1.0, 1.375, 0.0, 1.0, 1.5, 0.5},
		},
	},
	on_rightclick = function(pos, node, clicker, itemstack, pointed_thing)
		local name = clicker:get_player_name()
		RWeapons_ex.formsData[name] = {ctg_index = 0,craft_index=0,CraftScrollIDX=0,CraftsName="RealGuns"}
		core.show_formspec(name,"rw_ex_realguns:craft_categories", RWeapons_ex.CtgForm("RealGuns",0))
	end,
})

local crMats = RWeapons_ex.global_craft_materials
core.register_craft({
	output = "rw_ex_realguns:gun_bench",
	recipe = {
		{crMats.copper,crMats.ironBlock,crMats.copper},
		{"group:wood","group:wood","group:wood"},
		{crMats.iron,"",crMats.iron},
	}
})