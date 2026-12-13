local RecsTab = {name="Ammo",icon="rw_ex_realguns:45acp",crafts={}}
local craftRecs = RecsTab.crafts
local crMats = RWeapons_ex.global_craft_materials


core.register_craftitem("rw_ex_realguns:lead_blob", {
	description = "Tiny Lead Blob\n"..core.colorize("#aaffaa","When used, each 100 of those turns back into an ingot.").."",
	wield_scale = {x=0.5,y=0.5,z=0.5},
	inventory_image = "rangedweapons_bullet_residue.png",
	on_use = function(itemstack, player, pointed_thing)
		local itmCNT = itemstack:get_count()
		if itmCNT >= 100 then
			local AMT = math.floor(itmCNT/100)
			itemstack:take_item(100*AMT)
			local inv = player:get_inventory()
			local leadITM = RWeapons_ex.global_craft_materials["lead"].." "..AMT
			if inv:room_for_item("main",leadITM) then
				inv:add_item("main",leadITM)
			else
				core.add_item(player:get_pos(),leadITM)
			end
		else
			core.chat_send_player(player:get_player_name(),"You need at least 100 of those.")
		end
		return itemstack
	end,
	stack_max = 1000,
})
core.register_craftitem("rw_ex_realguns:du_blob", {
	description = "Tiny Depleted Uranium Blob\n"..core.colorize("#aaffaa","When used, each 100 of those turns back into an ingot.").."",
	wield_scale = {x=0.5,y=0.5,z=0.5},
	inventory_image = "rangedweapons_bullet_residue_du.png",
	on_use = function(itemstack, player, pointed_thing)
		local itmCNT = itemstack:get_count()
		if itmCNT >= 100 then
			local AMT = math.floor(itmCNT/100)
			itemstack:take_item(100*AMT)
			local inv = player:get_inventory()
			local duITM = RWeapons_ex.global_craft_materials["depletedUranium"].." "..AMT
			if inv:room_for_item("main",duITM) then
				inv:add_item("main",duITM)
			else
				core.add_item(player:get_pos(),duITM)
			end
		else
			core.chat_send_player(player:get_player_name(),"You need at least 100 of those.")
		end
		return itemstack
	end,
	stack_max = 1000,
})
---
--- casings
---
core.register_craftitem("rw_ex_realguns:casing", {
	description = "Brass Casing",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_casing.png",
	stack_max = 1000,
})
table.insert(craftRecs,{item="rw_ex_realguns:casing",amount = 30,recipe={{crMats.brass,2}} })
core.register_craftitem("rw_ex_realguns:long_casing", {
	description = "Long Brass Casing",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_long_casing.png",
	stack_max = 1000,
})
table.insert(craftRecs,{item="rw_ex_realguns:long_casing",amount = 15,recipe={{crMats.brass,2}} })
core.register_craftitem("rw_ex_realguns:wide_casing", {
	description = "Wide Brass Casing",
	wield_scale = {x=1.0,y=1.0,z=1.25},
	inventory_image = "rangedweapons_wide_casing.png",
	stack_max = 1000,
})
table.insert(craftRecs,{item="rw_ex_realguns:wide_casing",amount = 12,recipe={{crMats.brass,2}} })
core.register_craftitem("rw_ex_realguns:huge_casing", {
	description = "Huge Brass Casing",
	wield_scale = {x=1.25,y=1.25,z=2.0},
	inventory_image = "rangedweapons_huge_casing.png",
	stack_max = 200,
})
table.insert(craftRecs,{item="rw_ex_realguns:huge_casing",amount = 4,recipe={{crMats.brass,2}} })
core.register_craftitem("rw_ex_realguns:40mm_casing", {
	description = "40mm Casing",
	wield_scale = {x=1.0,y=1.0,z=3.0},
	inventory_image = "rangedweapons_casing_40mm.png",
	stack_max = 200,
})
table.insert(craftRecs,{item="rw_ex_realguns:40mm_casing",amount = 3,recipe={{crMats.brass,2},{crMats.iron,4}} })
core.register_craftitem("rw_ex_realguns:shotgun_casing", {
	description = "Shotgun Shell Casing",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_casing_shotgun.png",
	stack_max = 1000,
	groups = {shotgun_casing=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:shotgun_casing",amount = 40,recipe={{crMats.brass,2},{crMats.casingPlastic,16}} })

core.register_craftitem("rw_ex_realguns:shotgun_casing_slug", {
	description = "Shotgun Shell Casing",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_casing_shotgun_slug.png",
	stack_max = 1000,
	groups = {shotgun_casing=1,not_in_creative_inventory = 1}
})
core.register_craftitem("rw_ex_realguns:shotgun_casing_silver", {
	description = "Shotgun Shell Casing",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_casing_shotgun_silver.png",
	stack_max = 1000,
	groups = {shotgun_casing=1,not_in_creative_inventory = 1}
})

---
---
---

core.register_craftitem("rw_ex_realguns:9mm", {
	description = "9x19mm cartridges",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_9mm.png",
	casing = "rw_ex_realguns:casing",
	residue = "rw_ex_realguns:lead_blob 3",

	stack_max = 512,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		crit = 2,
		damage = {fleshy=2,knockback = 5},
		velocity = 40,
		forceLoss = 100,
		visual_size = {x=0.5, y=1.0, z=1.0},
		pen_mult_mob = 1.0,
		pen_mult_node = 1.0,
	},
	groups = {["9mm"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:9mm",amount = 30,recipe={{crMats.lead,2},{crMats.gunpowder,2},{"rw_ex_realguns:casing",30}} })

core.register_craftitem("rw_ex_realguns:9mm_hp", {
	description = "9x19mm hollow point cartridges",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_9mm_hollow.png",
	casing = "rw_ex_realguns:casing",
	residue = "rw_ex_realguns:lead_blob 3",
	stack_max = 512,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		crit = 6,
		armor_pen = {fleshy=-40},
		damage = {fleshy=5,knockback = 3},
		velocity = 40,
		forceLoss = 100,
		visual_size = {x=0.5, y=1.0, z=1.0},
		pen_mult_mob = 0.7,
		pen_mult_node = 0.7,
	},
	groups = {["9mm"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:9mm_hp",amount = 30,recipe={{crMats.lead,2},{crMats.gunpowder,2},{crMats.meseFrag,1},{"rw_ex_realguns:casing",30}} })



core.register_craftitem("rw_ex_realguns:45acp", {
	description = ".45 ACP cartridges",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_45acp.png",
	casing = "rw_ex_realguns:casing",
	residue = "rw_ex_realguns:lead_blob 4",
	stack_max = 384,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		crit = 3,
		damage = {fleshy=3,knockback = 7},
		velocity = 30,
		forceLoss = 100,
		visual_size = {x=0.5, y=1.0, z=1.0},
		pen_mult_mob = 1.05,
		pen_mult_node = 0.9,
	},
	groups = {["45acp"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:45acp",amount = 20,recipe={{crMats.lead,2},{crMats.gunpowder,2},{"rw_ex_realguns:casing",20}} })


if core.get_modpath("moreores") or core.get_modpath("xtraores_ex") then
core.register_craftitem("rw_ex_realguns:silver_blob", {
	description = "Tiny Silver Blob\n"..core.colorize("#aaffaa","When used, each 100 of those turns back into an ingot.").."",
	wield_scale = {x=0.5,y=0.5,z=0.5},
	inventory_image = "rangedweapons_bullet_residue_silver.png",
	on_use = function(itemstack, player, pointed_thing)
		local itmCNT = itemstack:get_count()
		if itmCNT >= 100 then
			local AMT = math.floor(itmCNT/100)
			itemstack:take_item(100*AMT)
			local inv = player:get_inventory()
			local silverITM = RWeapons_ex.global_craft_materials["silver"].." "..AMT
			if inv:room_for_item("main",silverITM) then
				inv:add_item("main",silverITM)
			else
				core.add_item(player:get_pos(),silverITM)
			end
		else
			core.chat_send_player(player:get_player_name(),"You need at least 100 of those.")
		end
		return itemstack
	end,
	stack_max = 1000,
})

local AgBulletDesc = core.colorize("#aaffaa","Deals increased damage to unholy mobs.\nSlightly increased damage to undead mobs\nHighly increased damage to lycantropes.")
local AgMobDMG = {["unholy"]={mult={fleshy=2}},["undead"]={mult={fleshy=1.5}},["lycan"]={mult={fleshy=3}}}

core.register_craftitem("rw_ex_realguns:9mm_silver", {
	description = "Silver 9x19mm cartridges",
	extra_desc = AgBulletDesc,
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_9mm_silver.png",
	casing = "rw_ex_realguns:casing",
	residue = "rw_ex_realguns:silver_blob 3",
	stack_max = 512,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot_silver.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		crit = 3,
		damage = {fleshy=1,knockback = 5},
		velocity = 40,
		forceLoss = 100,
		visual_size = {x=0.5, y=1.0, z=1.0},
		pen_mult_mob = 1.0,
		pen_mult_node = 1.0,
		dmgMobTypes = AgMobDMG,
	},
	groups = {["9mm"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:9mm_silver",amount = 30,recipe={{crMats.silver,2},{crMats.gunpowder,2},{"rw_ex_realguns:casing",30}} })
core.register_craftitem("rw_ex_realguns:12g_silver", {
	description = "Silver 12g shells",
	extra_desc = AgBulletDesc,
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_12g_silver.png",
	casing = "rw_ex_realguns:shotgun_casing_silver",
	stack_max = 128,

	ShotEntInitProps = {
		glow = 0,
		visual="sprite",
		textures = {"rangedweapons_buckshotball_silver.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		NoVelocityStretch = true,
		crit = 3,
		acc_mult = 0.25,
		damage = {fleshy=2,knockback = 10},
		velocity = 20,
		forceLoss = 250,
		visual_size = {x=0.375, y=0.375, z= 0.375},
		projCount = 12,
		dmgMobTypes = AgMobDMG,
	},
	groups = {["shell"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:12g_silver",amount = 6,recipe={{crMats.silver,4},{crMats.gunpowder,2},{"group:shotgun_casing",6}} })
core.register_craftitem("rw_ex_realguns:357mag_silver", {
	description = "Silver .357 Magnum cartridges",
	extra_desc = AgBulletDesc,
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_357mag_silver.png",
	casing = "rw_ex_realguns:wide_casing",
	residue = "rw_ex_realguns:silver_blob 10",
	stack_max = 192,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot_silver.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		crit = 5,
		damage = {fleshy=4,knockback = 10},
		velocity = 40,
		forceLoss = 90,
		visual_size = {x=0.5, y=1.0, z=1.0},
		pen_mult_mob = 1.35,
		pen_mult_node = 1.25,
		dmgMobTypes = AgMobDMG,
	},
	groups = {["357mag"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:357mag_silver",amount = 8,recipe={{crMats.silver,2},{crMats.gunpowder,2},{"rw_ex_realguns:wide_casing",8}} })

core.register_craftitem("rw_ex_realguns:556mm_silver", {
	description = "Silver 5.56x45mm cartridges",
	extra_desc = AgBulletDesc,
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_556mm_silver.png",
	casing = "rw_ex_realguns:long_casing",
	residue = "rw_ex_realguns:silver_blob 5",
	stack_max = 320,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot_silver.png"},
	},
	AmmoCaps = {		
		usePureRC = "optional",
		crit = 3,
		damage = {fleshy=3,knockback = 4},
		velocity = 55,
		forceLoss = 45,
		visual_size = {x=0.5, y=1.0, z= 1.0},
		pen_mult_mob = 1.25,
		pen_mult_node = 1.6,
		dmgMobTypes = AgMobDMG,
	},
	groups = {["5.56mm"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:556mm_silver",amount = 15,recipe={{crMats.silver,2},{crMats.gunpowder,2},{"rw_ex_realguns:long_casing",15}} })

core.register_craftitem("rw_ex_realguns:762mm_silver", {
	description = "Silver 7.62x51mm cartridges",
	extra_desc = AgBulletDesc,
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_762mm_silver.png",
	casing = "rw_ex_realguns:long_casing",
	residue = "rw_ex_realguns:silver_blob 8",
	stack_max = 256,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot_silver.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		crit = 4,
		armor_pen = {fleshy=10},
		damage = {fleshy=4,knockback = 7},
		velocity = 42,
		forceLoss = 50,
		visual_size = {x=0.5, y=1.0, z= 1.0},
		pen_mult_mob = 1.6,
		pen_mult_node = 1.25,
		dmgMobTypes = AgMobDMG,
	},
	groups = {["7.62mm"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:762mm_silver",amount = 10,recipe={{crMats.silver,2},{crMats.gunpowder,2},{"rw_ex_realguns:long_casing",10}} })

end

core.register_craftitem("rw_ex_realguns:357mag", {
	description = ".357 Magnum cartridges",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_357mag.png",
	casing = "rw_ex_realguns:wide_casing",
	residue = "rw_ex_realguns:lead_blob 10",
	stack_max = 192,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		crit = 4,
		damage = {fleshy=5,knockback = 10},
		velocity = 40,
		forceLoss = 90,
		visual_size = {x=0.5, y=1.0, z=1.0},
		pen_mult_mob = 1.35,
		pen_mult_node = 1.25,
	},
	groups = {["357mag"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:357mag",amount = 8,recipe={{crMats.lead,2},{crMats.gunpowder,2},{"rw_ex_realguns:wide_casing",8}} })
core.register_craftitem("rw_ex_realguns:44mag", {
	description = ".44 Magnum cartridges",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_44mag.png",
	casing = "rw_ex_realguns:wide_casing",
	residue = "rw_ex_realguns:lead_blob 11",
	stack_max = 192,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		crit = 5,
		damage = {fleshy=6,knockback = 12},
		velocity = 36,
		forceLoss = 90,
		visual_size = {x=0.5, y=1.0, z= 1.0},
		pen_mult_mob = 1.35,
		pen_mult_node = 1.25,
	},
	groups = {["44mag"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:44mag",amount = 6,recipe={{crMats.lead,2},{crMats.gunpowder,2},{"rw_ex_realguns:wide_casing",6}} })
core.register_craftitem("rw_ex_realguns:50ae", {
	description = ".50AE cartridges",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_50ae.png",
	casing = "rw_ex_realguns:wide_casing",
	residue = "rw_ex_realguns:lead_blob 20",
	stack_max = 96,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		crit = 8,
		damage = {fleshy=12,knockback = 20},
		velocity = 34,
		forceLoss = 80,
		visual_size = {x=0.75, y=1.5, z=1.5},
		pen_mult_mob = 2.5,
		pen_mult_node = 2.0,
	},
	groups = {["50ae"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:50ae",amount = 4,recipe={{crMats.lead,2},{crMats.gunpowder,3},{"rw_ex_realguns:wide_casing",4}} })
core.register_craftitem("rw_ex_realguns:556mm", {
	description = "5.56x45mm cartridges",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_556mm.png",
	casing = "rw_ex_realguns:long_casing",
	residue = "rw_ex_realguns:lead_blob 5",
	stack_max = 320,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		crit = 2,
		damage = {fleshy=4,knockback = 4},
		velocity = 55,
		forceLoss = 45,
		visual_size = {x=0.5, y=1.0, z= 1.0},
		pen_mult_mob = 1.25,
		pen_mult_node = 1.6,
	},
	groups = {["5.56mm"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:556mm",amount = 15,recipe={{crMats.lead,2},{crMats.gunpowder,2},{"rw_ex_realguns:long_casing",15}} })

if not core.get_modpath("mcl_core") then
core.register_craftitem("rw_ex_realguns:556mm_ap", {
	description = "5.56x45mm Armor Piercing cartridges",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_556mm_ap.png",
	casing = "rw_ex_realguns:long_casing",
	residue = "rw_ex_realguns:du_blob 5",
	stack_max = 320,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",	
		armor_pen = {fleshy=30},
		crit = 2,
		damage = {fleshy=3,knockback = 3},
		velocity = 55,
		forceLoss = 90,
		visual_size = {x=0.5, y=1.0, z= 1.0},
		pen_mult_mob = 1.5,
		pen_mult_node = 1.75,
	},
	groups = {["5.56mm"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:556mm_ap",amount = 15,recipe={{crMats.depletedUranium,1},{crMats.gunpowder,2},{"rw_ex_realguns:long_casing",15}} })
core.register_craftitem("rw_ex_realguns:762mm_ap", {
	description = "7.62x51mm Armor Piercing cartridges",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_762mm_ap.png",
	casing = "rw_ex_realguns:long_casing",
	residue = "rw_ex_realguns:du_blob 8",
	stack_max = 256,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		crit = 3,
		armor_pen = {fleshy=35},
		damage = {fleshy=4,knockback = 5},
		velocity = 42,
		forceLoss = 50,
		visual_size = {x=0.5, y=1.0, z= 1.0},
		pen_mult_mob = 1.75,
		pen_mult_node = 1.50,
	},
	groups = {["7.62mm"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:762mm_ap",amount = 10,recipe={{crMats.depletedUranium,2},{crMats.gunpowder,2},{"rw_ex_realguns:long_casing",10}} })
end

core.register_craftitem("rw_ex_realguns:57mm", {
	description = "5.7x28mm cartridges",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_57mm.png",
	casing = "rw_ex_realguns:long_casing",
	residue = "rw_ex_realguns:lead_blob 4",
	stack_max = 480,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		armor_pen = {fleshy=25},
		crit = 4,
		damage = {fleshy=2,knockback = 2},
		velocity = 70,
		forceLoss = 85,
		visual_size = {x=0.5, y=1.0, z= 1.0},
		pen_mult_mob = 1.1,
		pen_mult_node = 0.9,
	},
	groups = {["5.7mm"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:57mm",amount = 20,recipe={{crMats.lead,2},{crMats.gunpowder,2},{"rw_ex_realguns:casing",20}} })

core.register_craftitem("rw_ex_realguns:762mm", {
	description = "7.62x51mm cartridges",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_762mm.png",
	casing = "rw_ex_realguns:long_casing",
	residue = "rw_ex_realguns:lead_blob 8",
	stack_max = 256,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		crit = 3,
		armor_pen = {fleshy=10},
		damage = {fleshy=5,knockback = 7},
		velocity = 42,
		forceLoss = 50,
		visual_size = {x=0.5, y=1.0, z= 1.0},
		pen_mult_mob = 1.6,
		pen_mult_node = 1.25,
	},
	groups = {["7.62mm"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:762mm",amount = 10,recipe={{crMats.lead,2},{crMats.gunpowder,2},{"rw_ex_realguns:long_casing",10}} })

core.register_craftitem("rw_ex_realguns:50bmg", {
	description = "50BMG round",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_50bmg.png",
	casing = "rw_ex_realguns:huge_casing",
	residue = "rw_ex_realguns:lead_blob 40",
	stack_max = 25,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot.png"},
		visual_size = {x=2.0, y=2.0, z=2.0}
	},
	AmmoCaps = {
		usePureRC = "optional",
		armor_pen = {fleshy=50},
		crit = 5,
		damage = {fleshy=15,knockback = 25},
		velocity = 50,
		forceLoss = 50,
		visual_size = {x=2.0, y=2.0, z=2.0},
		pen_mult_mob = 5.0,
		pen_mult_node = 2.5,
	},
	groups = {["50bmg"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:50bmg",amount = 2,recipe={{crMats.lead,2},{crMats.gunpowder,4},{"rw_ex_realguns:huge_casing",2}} })
core.register_craftitem("rw_ex_realguns:12g", {
	description = "12g shells",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_12g.png",
	casing = "rw_ex_realguns:shotgun_casing",
	stack_max = 128,

	ShotEntInitProps = {
		glow = 0,
		visual="sprite",
		textures = {"rangedweapons_buckshotball.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		NoVelocityStretch = true,
		crit = 2,
		acc_mult = 0.25,
		damage = {fleshy=2,knockback = 10},
		velocity = 20,
		forceLoss = 250,
		visual_size = {x=0.375, y=0.375, z= 0.375},
		projCount = 12,

	},
	groups = {["shell"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:12g",amount = 6,recipe={{crMats.lead,4},{crMats.gunpowder,2},{"group:shotgun_casing",6}} })
core.register_craftitem("rw_ex_realguns:slug", {
	description = "Slug shells",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_slug.png",
	casing = "rw_ex_realguns:shotgun_casing_slug",
	residue = "rw_ex_realguns:lead_blob",
	stack_max = 384,
	ShotEntInitProps = {
		glow = 0,
		visual="sprite",
		textures = {"rangedweapons_buckshotball.png"},
	},
	AmmoCaps = {
		usePureRC = "optional",
		NoVelocityStretch = true,
		acc_mult = 1.25,
		crit = 10,
		damage = {fleshy=10,knockback = 16},
		velocity = 40,
		forceLoss = 100,
		visual_size = {x=0.5, y=0.5, z= 0.35},
	},
	groups = {["shell"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:slug",amount = 6,recipe={{crMats.lead,2},{crMats.gunpowder,4},{"group:shotgun_casing",6}} })




core.register_craftitem("rw_ex_realguns:40mm", {
	description = "40mm Grenade",
	extra_desc = core.colorize("#aaffaa","Explodes on impact."),
	wield_scale = {x=1.5,y=1.5,z=3.75},
	inventory_image = "rangedweapons_40mm.png",
	casing = "rw_ex_realguns:40mm_casing",
	stack_max = 24,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 2,
		textures = {"rangedweapons_bulletshot_b.png"},
		visual_size = {x=1.5, y=2.5, z=2.5},
	},
	AmmoCaps = {
		damage = {fleshy=10,knockback = 15},
		velocity = 25,
		forceLoss = 100,
		visual_size = {x=1.5, y=2.5, z=2.5},
		pen_mult_mob = 1.0,
		pen_mult_node = 1.0,
			OnForceDepleted = function(reason,proj)
			RWeapons_ex.MakeExplosion(proj.object:get_pos(),{power=3,range=5,causer = proj.owner,damage = proj.ProjProps.damage})
			end,
	},
	groups = {["40mm"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:40mm",amount = 2,recipe={{crMats.brass,1},{crMats.gunpowder,6},{"rw_ex_realguns:40mm_casing",2}} })

core.register_craftitem("rw_ex_realguns:rocket", {
	description = "Rocket Propelled Grenade",
	extra_desc = core.colorize("#aaffaa","Explodes on impact."),
	wield_scale = {x=1.0,y=1.0,z=2.0},
	inventory_image = "rangedweapons_rocket.png",
	BehindIMG = "rangedweapons_rocket_inserted.png",
	stack_max = 16,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 7,
		textures = {"rangedweapons_bulletshot_b.png"},
		visual_size = {x=1.5, y=2.5, z=2.5},
	},
	AmmoCaps = {
		damage = {fleshy=15,knockback = 20},
		velocity = 25,
		forceLoss = 25,
		visual_size = {x=1.5, y=2.5, z=2.5},
		pen_mult_mob = 1.0,
		pen_mult_node = 1.0,
			OnStep = function(proj,dtime)
		if proj.lastpos then
		core.add_particle({
		pos = proj.lastpos,
		expirationtime = 1.5,
          	acceleration = {x=math.random(-10.0,10.0)/10, y=math.random(25.0,50.0)/10, z=math.random(-10.0,10.0)/10},
		size = (1 * (proj.force/4))+6,
		collisiondetection = true,
		texture = "rangedweapons_boom_smokeball_rocket.png",
     		animation = {type="vertical_frames", aspect_w=8, aspect_h=8, length = 1.55,},
		glow = 7,
		})
		end
			end,
			OnForceDepleted = function(reason,proj)
					--core.chat_send_all(core.serialize(proj.lastpos))
				if proj.lastpos then 
					RWeapons_ex.MakeExplosion(proj.lastpos,{power=4,range=7,causer = proj.owner,damage = proj.ProjProps.damage})
				else
					if proj.object then
					RWeapons_ex.MakeExplosion(proj.object:get_pos(),{power=4,range=7,causer = proj.owner,damage = proj.ProjProps.damage})
					end
				end
			end,
	},
	groups = {["rocket"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:rocket",amount = 2,recipe={{crMats.iron,8},{crMats.gunpowder,8}} })

if RWeapons_ex.boom then
core.register_craftitem("rw_ex_realguns:destructive_rocket", {
	description = "Destructive Rocket Propelled Grenade",
	extra_desc = core.colorize("#aaffaa","Explodes on impact and damages terrain."),
	wield_scale = {x=1.0,y=1.0,z=2.0},
	inventory_image = "rangedweapons_destructive_rocket.png",
	BehindIMG = "rangedweapons_destructive_rocket_inserted.png",
	stack_max = 16,
	ShotEntInitProps = {
		visual = "mesh",
		mesh = "rw_simple_bullet.obj",
		glow = 7,
		textures = {"rangedweapons_bulletshot_b.png"},
		visual_size = {x=1.5, y=2.5, z=2.5},
	},
	AmmoCaps = {
		damage = {fleshy=15,knockback = 20},
		velocity = 25,
		forceLoss = 25,
		visual_size = {x=1.5, y=2.5, z=2.5},
		pen_mult_mob = 1.0,
		pen_mult_node = 1.0,
			OnStep = function(proj,dtime)
		if proj.lastpos then
		core.add_particle({
		pos = proj.lastpos,
		expirationtime = 1.5,
          	acceleration = {x=math.random(-10.0,10.0)/10, y=math.random(25.0,50.0)/10, z=math.random(-10.0,10.0)/10},
		size = (1 * (proj.force/4))+6,
		collisiondetection = true,
		texture = "rangedweapons_boom_smokeball_rocket.png",
     		animation = {type="vertical_frames", aspect_w=8, aspect_h=8, length = 1.55,},
		glow = 7,
		})
		end
			end,
			OnForceDepleted = function(reason,proj)
				if proj and proj.lastpos then
				RWeapons_ex.boom(proj.owner or nil,proj.lastpos, {radius = 4})
				end
			end,
	},
	groups = {["rocket"]=1}
})
table.insert(craftRecs,{item="rw_ex_realguns:destructive_rocket",amount = 2,recipe={{crMats.iron,8},{crMats.gunpowder,12},{crMats.meseFrag,1}} })
end




RWeapons_ex.AmmoGroupNames["9mm"] = "9x19mm"
RWeapons_ex.AmmoGroupNames["45acp"] = ".45 ACP"
RWeapons_ex.AmmoGroupNames["7.62mm"] = "7.62x51mm"
RWeapons_ex.AmmoGroupNames["5.56mm"] = "5.56x45mm"
RWeapons_ex.AmmoGroupNames["rocket"] = "Rockets"
RWeapons_ex.AmmoGroupNames["40mm"] = "40mm Grenades"
RWeapons_ex.AmmoGroupNames["shell"] = "Shotgun Shells"
RWeapons_ex.AmmoGroupNames["50bmg"] = ".50 BMG"
RWeapons_ex.AmmoGroupNames["5.7mm"] = "5.7x28mm"
RWeapons_ex.AmmoGroupNames["44mag"] = ".44 Magnum"
RWeapons_ex.AmmoGroupNames["357mag"] = ".357 Magnum"
RWeapons_ex.AmmoGroupNames["50ae"] = ".50 AE"

table.insert(RWeapons_ex.crafts_data["RealGuns"],RecsTab)


----------
---- tracers
----------


local RecsTabT = {name="Tracer Rounds",icon="rw_ex_realguns:9mm_tracer_red",crafts={}}
if RWeapons_ex.settings.tracers then

RWeapons_ex.TracerColors = {
{name="red",colorMod = "[hsl:0:0:0"},
{name="green",colorMod = "[hsl:120:0:0"},
{name="violet",colorMod = "[hsl:-75:0:0"},
{name="blue",colorMod = "[hsl:-120:0:0"},
{name="cyan",colorMod = "[hsl:180:0:0"},
{name="yellow",colorMod = "[hsl:60:0:0"},
{name="orange",colorMod = "[hsl:30:0:0"},
--{name="light_blue",colorMod = "[hsl:-150:0:50"},
{name="dark_green",colorMod = "[hsl:120:-25:-50"},
{name="magenta",colorMod = "[hsl:-40:0:0"},
{name="pink",colorMod = "[hsl:-20:0:50"},
{name="white",colorMod = "[hsl:0:-100:75"},
{name="grey",colorMod = "[hsl:0:-100:25"},
{name="dark_grey",colorMod = "[hsl:0:-100:-40"},
{name="black",colorMod = "[hsl:0:-100:-80"},
{name="brown",colorMod = "[hsl:30:-50:-50"},
}
local craftRecsT = RecsTabT.crafts
for _,tColor in ipairs(RWeapons_ex.TracerColors) do
-------
core.register_craftitem("rw_ex_realguns:9mm_tracer_"..tColor.name.."", {
	description = "9x19mm cartridges ("..tColor.name.." tracer)",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_9mm.png^(rangedweapons_9mm_tracer_overlay.png^"..tColor.colorMod..")",
	casing = "rw_ex_realguns:casing",
	residue = "rw_ex_realguns:lead_blob 3",
	stack_max = 512,
	ShotEntInitProps = {
		glow = 14,
		visual = "mesh",
		mesh = "rw_long_bullet.obj",
		textures = {"rangedweapons_bulletshot_tracer.png^"..tColor.colorMod..""},
	},
	AmmoCaps = {
		crit = 2,
		damage = {fleshy=2,knockback = 5},
		velocity = 40,
		forceLoss = 100,
		visual_size = {x=0.5, y=1.25, z= 1.25},
	},
	groups = {["9mm"]=1}
})
table.insert(craftRecsT,{item="rw_ex_realguns:9mm_tracer_"..tColor.name.."",amount = 50,recipe={{"rw_ex_realguns:9mm",50},{crMats[tColor.name],2},{crMats.meseFrag,1}} })
-------
core.register_craftitem("rw_ex_realguns:762mm_tracer_"..tColor.name.."", {
	description = "7.62x51mm cartridges ("..tColor.name.." tracer)",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_762mm.png^(rangedweapons_762mm_tracer_overlay.png^"..tColor.colorMod..")",
	casing = "rw_ex_realguns:long_casing",
	residue = "rw_ex_realguns:lead_blob 8",
	stack_max = 256,
	ShotEntInitProps = {
		glow = 14,
		visual = "mesh",
		mesh = "rw_long_bullet.obj",
		textures = {"rangedweapons_bulletshot_tracer.png^"..tColor.colorMod..""},
	},
	AmmoCaps = {
		crit = 3,
		armor_pen = {fleshy=10},
		damage = {fleshy=5,knockback = 7},
		velocity = 42,
		forceLoss = 50,
		visual_size = {x=0.5, y=1.0, z= 1.0},
		pen_mult_mob = 1.6,
		pen_mult_node = 1.25,
	},
	groups = {["7.62mm"]=1}
})
table.insert(craftRecsT,{item="rw_ex_realguns:762mm_tracer_"..tColor.name.."",amount = 50,recipe={{"rw_ex_realguns:762mm",50},{crMats[tColor.name],2},{crMats.meseFrag,1}} })
-------
core.register_craftitem("rw_ex_realguns:556mm_tracer_"..tColor.name.."", {
	description = "5.56x45mm cartridges ("..tColor.name.." tracer)",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_556mm.png^(rangedweapons_556mm_tracer_overlay.png^"..tColor.colorMod..")",
	casing = "rw_ex_realguns:long_casing",
	residue = "rw_ex_realguns:lead_blob 5",
	stack_max = 320,
	ShotEntInitProps = {
		glow = 14,
		visual = "mesh",
		mesh = "rw_long_bullet.obj",
		textures = {"rangedweapons_bulletshot_tracer.png^"..tColor.colorMod..""},
	},
	AmmoCaps = {
		crit = 2,
		damage = {fleshy=4,knockback = 4},
		velocity = 55,
		forceLoss = 45,
		visual_size = {x=0.5, y=1.0, z= 1.0},
		pen_mult_mob = 1.25,
		pen_mult_node = 1.6,
	},
	groups = {["5.56mm"]=1}
})
table.insert(craftRecsT,{item="rw_ex_realguns:556mm_tracer_"..tColor.name.."",amount = 50,recipe={{"rw_ex_realguns:556mm",50},{crMats[tColor.name],2},{crMats.meseFrag,1}} })
end
------
table.insert(RWeapons_ex.crafts_data["RealGuns"],RecsTabT)
end



-----
-----
-----