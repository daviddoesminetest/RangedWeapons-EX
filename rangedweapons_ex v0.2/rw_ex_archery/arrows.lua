core.register_craftitem("rw_ex_archery:crude_arrow", {
	description = "Crude Arrow",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_crude_arrow_inv.png",
	residue = "rw_ex_archery:crude_arrow",
	residueChance = 50,
	stack_max = 128,
	ShotEntInitProps = {
		glow=0,
		visual="mesh",
		textures = {"rangedweapons_arrow_crude.png"},
		mesh="rw_arrow.obj",
		visual_size = {x=6.25,y=6.25,z=6.25},
		backface_culling=false
	},
	AmmoCaps = {
		crit = 2,
		damage = {fleshy=1,knockback = 2},
		velocity = 10,
		forceLoss = 150,
		visual_size = {x=0.075, y=1.0, z= 0.75},
		pen_mult_mob = 0.5,
		pen_mult_node = 0.35,
	},
	ChargeStages = {
		"rangedweapons_crude_arrow_draw_1.png",
		"rangedweapons_crude_arrow_draw_2.png",	
		"rangedweapons_crude_arrow_draw_3.png",
	},
	groups = {["arrow"]=1}
})

core.register_craftitem("rw_ex_archery:flint_arrow", {
	description = "Flint Arrow",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_flint_arrow_inv.png",
	residue = "rw_ex_archery:flint_arrow",
	residueChance = 75,
	stack_max = 128,
	ShotEntInitProps = {
		glow=0,
		visual="mesh",
		textures = {"rangedweapons_arrow_flint.png"},
		mesh="rw_arrow.obj",
		visual_size = {x=6.25,y=6.25,z=6.25},
		backface_culling=false
	},
	AmmoCaps = {
		damage = {fleshy=4,knockback = 7},
		crit = 5,
		velocity = 25,
		forceLoss = 125,
		visual_size = {x=0.075, y=1.0, z= 0.75},
		pen_mult_mob = 0.5,
		pen_mult_node = 0.35,
	},
	ChargeStages = {
		"rangedweapons_flint_arrow_draw_1.png",
		"rangedweapons_flint_arrow_draw_2.png",	
		"rangedweapons_flint_arrow_draw_3.png",
	},
	groups = {["arrow"]=1}
})

core.register_craftitem("rw_ex_archery:steel_arrow", {
	description = "Steel Arrow",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_steel_arrow_inv.png",
	residue = "rw_ex_archery:steel_arrow",
	residueChance = 90,
	stack_max = 128,
	ShotEntInitProps = {
		glow=0,
		visual="mesh",
		textures = {"rangedweapons_arrow.png"},
		mesh="rw_arrow.obj",
		visual_size = {x=6.25,y=6.25,z=6.25},
		backface_culling=false
	},
	AmmoCaps = {
		damage = {fleshy=3,knockback = 5},
		crit = 3,
		velocity = 40,
		forceLoss = 100,
		visual_size = {x=0.075, y=1.0, z= 0.75},
		pen_mult_mob = 0.75,
		pen_mult_node = 0.5,
	},
	ChargeStages = {
		"rangedweapons_steel_arrow_draw_1.png",
		"rangedweapons_steel_arrow_draw_2.png",	
		"rangedweapons_steel_arrow_draw_3.png",
	},
	groups = {["arrow"]=1}
})

core.register_craftitem("rw_ex_archery:bronze_arrow", {
	description = "Bronze Arrow",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_bronze_arrow_inv.png",
	residue = "rw_ex_archery:bronze_arrow",
	residueChance = 85,
	stack_max = 128,
	ShotEntInitProps = {
		glow=0,
		visual="mesh",
		textures = {"rangedweapons_bronze_arrow.png"},
		mesh="rw_arrow.obj",
		visual_size = {x=6.25,y=6.25,z=6.25},
		backface_culling=false
	},
	AmmoCaps = {
		damage = {fleshy=4,knockback = 7},
		crit = 3,
		velocity = 30,
		forceLoss = 110,
		visual_size = {x=0.075, y=1.0, z= 0.75},
		pen_mult_mob = 0.5,
		pen_mult_node = 0.5,
	},
	ChargeStages = {
		"rangedweapons_bronze_arrow_draw_1.png",
		"rangedweapons_bronze_arrow_draw_2.png",	
		"rangedweapons_bronze_arrow_draw_3.png",
	},
	groups = {["arrow"]=1}
})

core.register_craftitem("rw_ex_archery:gold_arrow", {
	description = "Golden Arrow",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_gold_arrow_inv.png",
	residue = "rw_ex_archery:gold_arrow",
	residueChance = 50,
	stack_max = 128,
	ShotEntInitProps = {
		glow=0,
		visual="mesh",
		textures = {"rangedweapons_gold_arrow.png"},
		mesh="rw_arrow.obj",
		visual_size = {x=6.25,y=6.25,z=6.25},
		backface_culling=false
	},
	AmmoCaps = {
		damage = {fleshy=8,knockback = 10},
		crit = 5,
		velocity = 15,
		forceLoss = 150,
		visual_size = {x=0.075, y=1.0, z= 0.75},
		pen_mult_mob = 0.3,
		pen_mult_node = 0.3,
	},
	ChargeStages = {
		"rangedweapons_gold_arrow_draw_1.png",
		"rangedweapons_gold_arrow_draw_2.png",	
		"rangedweapons_gold_arrow_draw_3.png",
	},
	groups = {["arrow"]=1}
})

core.register_craftitem("rw_ex_archery:mese_arrow", {
	description = "Mese Arrow",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_mese_arrow_inv.png",
	residue = "rw_ex_archery:mese_arrow",
	residueChance = 96,
	stack_max = 128,
	ShotEntInitProps = {
		glow=0,
		visual="mesh",
		textures = {"rangedweapons_mese_arrow.png"},
		mesh="rw_arrow.obj",
		visual_size = {x=6.25,y=6.25,z=6.25},
		backface_culling=false
	},
	AmmoCaps = {
		damage = {fleshy=6,knockback = 3},
		crit = 4,
		velocity = 50,
		forceLoss = 90,
		visual_size = {x=0.075, y=1.0, z= 0.75},
		pen_mult_mob = 1.25,
		pen_mult_node = 1.0,
	},
	ChargeStages = {
		"rangedweapons_mese_arrow_draw_1.png",
		"rangedweapons_mese_arrow_draw_2.png",	
		"rangedweapons_mese_arrow_draw_3.png",
	},
	groups = {["arrow"]=1}
})

core.register_craftitem("rw_ex_archery:diamond_arrow", {
	description = "Diamond Arrow",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_diamond_arrow_inv.png",
	residue = "rw_ex_archery:diamond_arrow",
	residueChance = 98,
	stack_max = 128,
	ShotEntInitProps = {
		glow=0,
		visual="mesh",
		textures = {"rangedweapons_diamond_arrow.png"},
		mesh="rw_arrow.obj",
		visual_size = {x=6.25,y=6.25,z=6.25},
		backface_culling=false
	},
	AmmoCaps = {
		damage = {fleshy=7,knockback = 3},
		crit = 4,
		velocity = 55,
		forceLoss = 85,
		visual_size = {x=0.075, y=1.0, z= 0.75},
		pen_mult_mob = 1.35,
		pen_mult_node = 1.05,
	},
	ChargeStages = {
		"rangedweapons_diamond_arrow_draw_1.png",
		"rangedweapons_diamond_arrow_draw_2.png",	
		"rangedweapons_diamond_arrow_draw_3.png",
	},
	groups = {["arrow"]=1}
})

if core.get_modpath("moreores") or core.get_modpath("xtraores_ex") then

core.register_craftitem("rw_ex_archery:silver_arrow", {
	description = "Silver Arrow",
	extra_desc = core.colorize("#aaffaa","Deals increased damage to unholy mobs.\nSlightly increased damage to undead mobs\nHighly increased damage to lycantropes."),
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_silver_arrow_inv.png",
	residue = "rw_ex_archery:silver_arrow",
	residueChance = 85,
	stack_max = 128,
	ShotEntInitProps = {
		glow=0,
		visual="mesh",
		textures = {"rangedweapons_silver_arrow.png"},
		mesh="rw_arrow.obj",
		visual_size = {x=6.25,y=6.25,z=6.25},
		backface_culling=false
	},
	AmmoCaps = {
		damage = {fleshy=2,knockback = 6},
		dmgMobTypes = {["unholy"]={mult={fleshy=2}},["undead"]={mult={fleshy=1.5}},["lycan"]={mult={fleshy=3}}},
		crit = 4,
		velocity = 35,
		forceLoss = 120,
		visual_size = {x=0.075, y=1.0, z= 0.75},
		pen_mult_mob = 0.675,
		pen_mult_node = 0.5,
	},
	ChargeStages = {
		"rangedweapons_silver_arrow_draw_1.png",
		"rangedweapons_silver_arrow_draw_2.png",	
		"rangedweapons_silver_arrow_draw_3.png",
	},
	groups = {["arrow"]=1}
})
core.register_craftitem("rw_ex_archery:mithril_arrow", {
	description = "Mithril Arrow",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_mithril_arrow_inv.png",
	residue = "rw_ex_archery:mithril_arrow",
	residueChance = 98,
	stack_max = 128,
	ShotEntInitProps = {
		glow=0,
		visual="mesh",
		textures = {"rangedweapons_mithril_arrow.png"},
		mesh="rw_arrow.obj",
		visual_size = {x=6.25,y=6.25,z=6.25},
		backface_culling=false
	},
	AmmoCaps = {
		damage = {fleshy=10,knockback = 5},
		crit = 4,
		velocity = 45,
		forceLoss = 100,
		visual_size = {x=0.075, y=1.0, z= 0.75},
		pen_mult_mob = 0.9,
		pen_mult_node = 0.5,
	},
	ChargeStages = {
		"rangedweapons_mithril_arrow_draw_1.png",
		"rangedweapons_mithril_arrow_draw_2.png",	
		"rangedweapons_mithril_arrow_draw_3.png",
	},
	groups = {["arrow"]=1}
})


end

RWeapons_ex.AmmoGroupNames["arrow"] = "Arrows"