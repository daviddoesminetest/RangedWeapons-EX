


local mats = RWeapons_ex.global_craft_materials




minetest.register_craft({
	output = "rw_ex_throwables:wood_shuriken 16",
	recipe = {
		{"",mats.wood,""},
		{mats.wood,"",mats.wood},
		{"",mats.wood,""},
	}
})
minetest.register_craft({
	output = "rw_ex_throwables:stone_shuriken 16",
	recipe = {
		{"",mats.stone,""},
		{mats.stone,"",mats.stone},
		{"",mats.stone,""},
	}
})
minetest.register_craft({
	output = "rw_ex_throwables:bronze_shuriken 16",
	recipe = {
		{"",mats.bronze,""},
		{mats.bronze,"",mats.bronze},
		{"",mats.bronze,""},
	}
})
minetest.register_craft({
	output = "rw_ex_throwables:steel_shuriken 16",
	recipe = {
		{"",mats.steel,""},
		{mats.steel,"",mats.steel},
		{"",mats.steel,""},
	}
})
minetest.register_craft({
	output = "rw_ex_throwables:gold_shuriken 16",
	recipe = {
		{"",mats.gold,""},
		{mats.gold,"",mats.gold},
		{"",mats.gold,""},
	}
})
minetest.register_craft({
	output = "rw_ex_throwables:mese_shuriken 16",
	recipe = {
		{"",mats.mese,""},
		{mats.mese,"",mats.mese},
		{"",mats.mese,""},
	}
})
minetest.register_craft({
	output = "rw_ex_throwables:diamond_shuriken 16",
	recipe = {
		{"",mats.diamond,""},
		{mats.diamond,"",mats.diamond},
		{"",mats.diamond,""},
	}
})



minetest.register_craft({
	output = "rw_ex_throwables:he_grenade 2",
	recipe = {
		{"",mats.meseFrag},
		{mats.steel,mats.gunpowder},
		{mats.steel,mats.gunpowder},
	}
})

minetest.register_craft({
	output = "rw_ex_throwables:javelin",
	recipe = {
		{mats.flint,mats.flint,""},
		{mats.string,"group:stick",""},
		{"","","group:stick"},
	}
})


if core.get_modpath("moreores") or core.get_modpath("xtraores_ex") then
core.register_craft({
	output = "rw_ex_throwables:silver_shuriken 16",
	recipe = {
		{"",mats.silver,""},
		{mats.silver,"",mats.silver},
		{"",mats.silver,""},
	}
})
core.register_craft({
	output = "rw_ex_throwables:mithril_shuriken 16",
	recipe = {
		{"",mats.mithril,""},
		{mats.mithril,"",mats.mithril},
		{"",mats.mithril,""},
	}
})
end