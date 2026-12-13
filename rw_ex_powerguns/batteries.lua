local crMats = RWeapons_ex.global_craft_materials
RWeapons_ex.pwrPenNodeGroups = {["water"]=RWeapons_ex.ColNodeGroups["water"],
			["rw_pass_proj"]=RWeapons_ex.ColNodeGroups["rw_pass_proj"],
			["rw_block_proj"]=RWeapons_ex.ColNodeGroups["rw_block_proj"],
			["leaves"]=RWeapons_ex.ColNodeGroups["leaves"],
			["choppy"] = {pen_resistance = {["default"]=20}},
			["wool"] = {pen_resistance = {["default"]=5}},
			["cracky"]={pen_resistance = {["default"]=10000}},
			["sand"]={pen_resistance = {["default"]=10000}},
			["soil"]={pen_resistance = {["default"]=10000}},
}
RWeapons_ex.pwrPenNodes = {["default:glass"] = {pen_resistance = -0.05,res_IsMult = true},["default:obsidian_glass"] = {pen_resistance = 500},
	["doors:door_glass_a"] = {pen_resistance = -0.02,res_IsMult = true},
	["doors:door_glass_b"] = {pen_resistance = -0.02,res_IsMult = true},
	["doors:door_glass_c"] = {pen_resistance = -0.02,res_IsMult = true},
	["doors:door_glass_d"] = {pen_resistance = -0.02,res_IsMult = true},
	["xpanes:pane_flat"] = {pen_resistance = -0.02,res_IsMult = true},
	["xpanes:pane"] = {pen_resistance = -0.02,res_IsMult = true},
}

			

core.register_tool("rw_ex_powerguns:admin_battery", {
	description = "Admin Powergun Battery",
	extra_desc = core.colorize("#aaffaa","Secondary Use to instantly set charge to 9999."),
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_admin_battery.png",
	stack_max = 1,
		on_secondary_use = function(itemstack, player, pointed_thing)
			local regItem = core.registered_items[itemstack:get_name()]
			local meta = itemstack:get_meta()
			meta:set_int("ammo_cap",9999)
			return RWeapons_ex.CreateAmmoContainerDesc(itemstack)
		end,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_ray.obj",
		glow = 69,
		textures = {"rangedweapons_admin_ray.png"},
		use_texture_alpha = true,
	},
	AmmoCaps = {
		ColNodes = RWeapons_ex.pwrPenNodes,
		ColNodeGroups = RWeapons_ex.pwrPenNodeGroups,
		cantFall = true,
		capacity = 9999,
		damage = {fleshy=10,knockback = 10},
		forceLoss = 100,
		visual_size = {x=1.0, y=1.5, z= 1.5},
		pen_mult_mob = 1.0,
		pen_mult_node = 1.0,
	},
	groups = {["battery"]=1}
})

core.register_tool("rw_ex_powerguns:small_battery", {
	description = "Small Powergun Battery",
	extra_desc = core.colorize("#aaffaa","Can be charged using\nPowergun Battery Charger"),
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_small_battery.png",
	stack_max = 1,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_ray.obj",
		glow = 69,
		textures = {"rangedweapons_cyan_ray.png"},
		use_texture_alpha = true,
	},
	AmmoCaps = {
		ColNodes = RWeapons_ex.pwrPenNodes,
		ColNodeGroups = RWeapons_ex.pwrPenNodeGroups,
		cantFall = true,
		capacity = 200,
		forceLoss = 100,
		visual_size = {x=1.0, y=1.5, z= 1.5},
		pen_mult_mob = 1.0,
		pen_mult_node = 1.0,
	},
	groups = {["battery"]=1}
})
table.insert(RWeapons_ex.crafts_data["PWRguns"][1].crafts,
{item="rw_ex_powerguns:small_battery",recipe={
	{crMats.stainlessSteel,6},{crMats.gold,12},{crMats.copper,12},{crMats.uranium,1},{crMats.diamond,4}} 
})
core.register_tool("rw_ex_powerguns:average_battery", {
	description = "Powergun Battery",
	extra_desc = core.colorize("#aaffaa","Can be charged using\nPowergun Battery Charger"),
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_average_battery.png",
	stack_max = 1,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_ray.obj",
		glow = 69,
		textures = {"rangedweapons_cyan_ray.png"},
		use_texture_alpha = true,
	},
	AmmoCaps = {
		ColNodes = RWeapons_ex.pwrPenNodes,
		ColNodeGroups = RWeapons_ex.pwrPenNodeGroups,
		cantFall = true,
		capacity = 500,
		forceLoss = 100,
		visual_size = {x=1.0, y=1.5, z= 1.5},
		pen_mult_mob = 1.0,
		pen_mult_node = 1.0,
	},
	groups = {["battery"]=1}
})
table.insert(RWeapons_ex.crafts_data["PWRguns"][1].crafts,
{item="rw_ex_powerguns:average_battery",recipe={
	{crMats.stainlessSteel,20},{crMats.gold,40},{crMats.copper,40},{crMats.uranium,3},{crMats.diamond,15}} 
})

RWeapons_ex.AmmoGroupNames["battery"] = "P.G. Battery charge"