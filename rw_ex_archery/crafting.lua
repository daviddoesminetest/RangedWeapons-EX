

local mats = RWeapons_ex.global_craft_materials


core.register_craft({
	output = "rw_ex_archery:crude_bow",
	recipe = {
		{"group:stick","group:stick"},
		{"group:stick",mats.cheapRope},
	}
})
core.register_craft({
	output = "rw_ex_archery:bow",
	recipe = {
		{"","group:stick","group:stick"},
		{"group:stick","",mats.string},
		{"group:stick",mats.string,""},
	}
})
core.register_craft({
	output = "rw_ex_archery:longbow",
	recipe = {
		{mats.leather,"group:wood","group:wood"},
		{"group:wood","",mats.string},
		{"group:wood",mats.string,mats.string},
	}
})
core.register_craft({
	output = "rw_ex_archery:recurve_bow",
	recipe = {
		{mats.gripPlastic,mats.iron,mats.iron},
		{mats.iron,"",mats.string},
		{mats.iron,mats.string,mats.string},
	}
})

core.register_craft({
	output = "rw_ex_archery:crossbow",
	recipe = {
		{mats.iron,"group:wood","group:wood"},
		{"group:wood",mats.iron,mats.string},
		{"group:wood",mats.string,"group:wood"},
	}
})


core.register_craft({
	output = "rw_ex_archery:mese_repeater",
	recipe = {
		{mats.iron,mats.iron,mats.iron},
		{"rw_ex_archery:crossbow",mats.mese,mats.mese},
		{"",mats.mese,mats.mese},
	}
})


core.register_craft({
	output = "rw_ex_archery:crude_arrow 4",
	recipe = {
		{"","",mats.stone},
		{"","group:stick",""},
		{mats.leaves,"",""},
	}
})
core.register_craft({
	output = "rw_ex_archery:flint_arrow 4",
	recipe = {
		{"","",mats.flint},
		{"","group:stick",""},
		{mats.feather,"",""},
	}
})
core.register_craft({
	output = "rw_ex_archery:bronze_arrow 4",
	recipe = {
		{"","",mats.bronze},
		{"","group:stick",""},
		{mats.paper,"",""},
	}
})
core.register_craft({
	output = "rw_ex_archery:steel_arrow 4",
	recipe = {
		{"","",mats.iron},
		{"","group:stick",""},
		{mats.paper,"",""},
	}
})
core.register_craft({
	output = "rw_ex_archery:gold_arrow 4",
	recipe = {
		{"","",mats.gold},
		{"","group:stick",""},
		{mats.paper,"",""},
	}
})
core.register_craft({
	output = "rw_ex_archery:mese_arrow 6",
	recipe = {
		{"","",mats.mese},
		{"",mats.iron,""},
		{mats.paper,"",""},
	}
})
core.register_craft({
	output = "rw_ex_archery:diamond_arrow 6",
	recipe = {
		{"","",mats.diamond},
		{"",mats.iron,""},
		{mats.paper,"",""},
	}
})

if core.get_modpath("moreores") then
core.register_craft({
	output = "rw_ex_archery:mithril_repeater",
	recipe = {
		{mats.silver,mats.silver,mats.silver},
		{"rw_ex_archery:crossbow",mats.mithril,mats.mithril},
		{"",mats.mithril,mats.mithril},
	}
})
end

if core.get_modpath("moreores") or core.get_modpath("xtraores_ex") then
core.register_craft({
	output = "rw_ex_archery:silver_arrow 4",
	recipe = {
		{"","",mats.silver},
		{"","group:stick",""},
		{mats.paper,"",""},
	}
})
core.register_craft({
	output = "rw_ex_archery:mithril_arrow 4",
	recipe = {
		{"","",mats.mithril},
		{"","group:stick",""},
		{mats.paper,"",""},
	}
})
end