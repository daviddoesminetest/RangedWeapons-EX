
local RecsTab = {name="Pistols",icon="rw_ex_realguns:m9",crafts={}}
local craftRecs = RecsTab.crafts
local crMats = RWeapons_ex.global_craft_materials





RWeapons_ex.RegisterGun("rw_ex_realguns:m9",{
	wield_scale = {x=1.5,y=1.5,z=1.25},
	desc = "M9",
	gunType = "pistol",
	inventory_image = "rangedweapons_beretta.png^rangedweapons_beretta_mag.png",
	init_image = "rangedweapons_beretta.png",
	durability = 690,
	eject_casing = true,
	muzzleFlash = {flashSize=3},
	defaultOverlays = {
		["mag"]={img="rangedweapons_beretta_mag.png"},
	},
	MagDropProps = {
		wield_item = RWeapons_ex.MakeProjectileItem("rangedweapons_mag_pistol.png"),
		visual_size = {x=0.15, y=0.15, z=0.25},
		collisionbox = {-0.075, -0.075, -0.075, 0.075, 0.075, 0.075},
	},
	ammo = {["group:9mm"]={max=15,use=1} },
		crit = 5,
		pen_mult_mob = 1.0,
		pen_mult_node = 1.0,
		cooldown = 0.20,
		accuracy = 92,
		recoil = 35,
		damage = {fleshy=4,knockback = 5},
		velocity = 36,
		forceLossMult = 0.9,
		shootSound = {name="rw_pistol_b"},
		unloadSound = {name="rw_mag_out"},
	FullAuto = false,
	mobility = 95,
	aim_zoom = 1.25,
	sneak_acc_mult = 3.0,
	RW_anim = RWeapons_ex.commonAnims["pistol"],
	gun_icon = "rangedweapons_beretta.png^rangedweapons_beretta_mag.png",
	ReloadStages = {{texture = "rangedweapons_beretta_rld.png",delay = 0.6,sound={name="rw_mag_in"}}},
	OnMagEmpty = function(player,itemstack)
		return RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG="rangedweapons_beretta_rld.png"})
	end,
})
table.insert(craftRecs,{item="rw_ex_realguns:m9",recipe={{crMats.iron,10},{crMats.gripPlastic,2},{crMats.meseFrag,2}} })



RWeapons_ex.RegisterGun("rw_ex_realguns:makarov",{
	wield_scale = {x=1.5,y=1.5,z=1.25},
	desc = "Makarov's pistol",
	gunType = "pistol",
	inventory_image = "rangedweapons_makarov.png",
	init_image = "rangedweapons_makarov.png",
	durability = 840,
	crit = 4,
	eject_casing = true,
	muzzleFlash = {flashSize=3},
	MagDropProps = {
		wield_item = RWeapons_ex.MakeProjectileItem("rangedweapons_mag_pistol.png"),
		visual_size = {x=0.15, y=0.15, z=0.25},
		collisionbox = {-0.075, -0.075, -0.075, 0.075, 0.075, 0.075},
	},
	ammo = {["group:9mm"]={max=8,use=1} },
		pen_mult_mob = 1.0,
		pen_mult_node = 1.0,
		cooldown = 0.25,
		accuracy = 88,
		recoil = 40,
		damage = {fleshy=3,knockback = 5},
		velocity = 32,
		forceLossMult = 1.0,
		shootSound = {name="rw_pistol_b"},
		unloadSound = {name="rw_mag_out"},
	FullAuto = false,
	mobility = 97,
	aim_zoom = 1.2,
	sneak_acc_mult = 3.0,
	RW_anim = RWeapons_ex.commonAnims["pistol"],
	gun_icon = "rangedweapons_makarov.png",
	ReloadStages = {{texture = "rangedweapons_makarov_rld.png",delay = 0.7,sound={name="rw_mag_in"}}},
	OnMagEmpty = function(player,itemstack)
		return RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG="rangedweapons_makarov_rld.png"})
	end,
})
table.insert(craftRecs,{item="rw_ex_realguns:makarov",recipe={{crMats.iron,10},{crMats.wood,4}} })

RWeapons_ex.RegisterGun("rw_ex_realguns:luger",{
	wield_scale = {x=1.5,y=1.5,z=1.25},
	desc = "Luger",
	gunType = "pistol",
	crit = 3,
	inventory_image = "rangedweapons_luger.png",
	init_image = "rangedweapons_luger.png",
	durability = 480,
	eject_casing = true,
	muzzleFlash = {flashSize=3},
	MagDropProps = {
		wield_item = RWeapons_ex.MakeProjectileItem("rangedweapons_mag_pistol.png"),
		visual_size = {x=0.15, y=0.15, z=0.25},
		collisionbox = {-0.075, -0.075, -0.075, 0.075, 0.075, 0.075},
	},
	ammo = {["group:9mm"]={max=8,use=1} },
		pen_mult_mob = 1.0,
		pen_mult_node = 1.0,
		cooldown = 0.35,
		accuracy = 92,
		recoil = 40,
		damage = {fleshy=4,knockback = 5},
		velocity = 40,
		forceLossMult = 1.0,
		shootSound = {name="rw_pistol_b"},
		unloadSound = {name="rw_mag_out"},
	FullAuto = false,
	mobility = 96,
	aim_zoom = 1.2,
	sneak_acc_mult = 3.0,
	RW_anim = RWeapons_ex.commonAnims["pistol"],
	gun_icon = "rangedweapons_luger.png",
	ReloadStages = {{texture = "rangedweapons_luger.png",delay = 0.8,sound={name="rw_mag_in"}}},
	OnMagEmpty = function(player,itemstack)
		return RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG="rangedweapons_luger.png"})
	end,
})
table.insert(craftRecs,{item="rw_ex_realguns:luger",recipe={{crMats.iron,8},{crMats.wood,4}} })

RWeapons_ex.RegisterGun("rw_ex_realguns:glock",{
	wield_scale = {x=1.5,y=1.5,z=1.33},
	desc = "Glock 17",
	gunType = "pistol",
	crit = 4,
	inventory_image = "rangedweapons_glock.png^rangedweapons_glock_mag.png",
	init_image = "rangedweapons_glock.png",
	durability = 765,
	eject_casing = true,
	muzzleFlash = {flashSize=3},
	defaultOverlays = {
		["mag"]={img="rangedweapons_glock_mag.png"},
	},
	MagDropProps = {
		wield_item = RWeapons_ex.MakeProjectileItem("rangedweapons_mag_pistol.png"),
		visual_size = {x=0.15, y=0.15, z=0.25},
		collisionbox = {-0.075, -0.075, -0.075, 0.075, 0.075, 0.075},
	},
	ammo = {["group:9mm"]={max=17,use=1}},
		pen_mult_mob = 1.0,
		pen_mult_node = 1.0,
		cooldown = 0.18,
		accuracy = 94,
		recoil = 40,
		damage = {fleshy=4,knockback = 5},
		velocity = 32,
		forceLossMult = 0.9,
		shootSound = {name="rw_pistol_b"},
		unloadSound = {name="rw_mag_out"},
	FullAuto = false,
	aim_zoom = 1.25,
	sneak_acc_mult = 3.0,
	mobility = 97,
	RW_anim = RWeapons_ex.commonAnims["pistol"],
	gun_icon = "rangedweapons_glock.png^rangedweapons_glock_mag.png",
	ReloadStages = {{texture = "rangedweapons_glock_rld.png",delay = 0.65,sound={name="rw_mag_in"}}},
	OnMagEmpty = function(player,itemstack)
		return RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG="rangedweapons_glock_rld.png"})
	end,
})
table.insert(craftRecs,{item="rw_ex_realguns:glock",recipe={{crMats.iron,6},{crMats.plastic,10},{crMats.meseFrag,2}} })

RWeapons_ex.RegisterGun("rw_ex_realguns:usp",{
	wield_scale = {x=1.5,y=1.5,z=1.33},
	desc = "USP",
	gunType = "pistol",
	crit = 4,
	inventory_image = "rangedweapons_usp.png^rangedweapons_usp_mag.png",
	init_image = "rangedweapons_usp.png",
	durability = 680,
	eject_casing = true,
	muzzleFlash = {flashSize=3},
	defaultOverlays = {
		["mag"]={img="rangedweapons_usp_mag.png"},
	},
	MagDropProps = {
		wield_item = RWeapons_ex.MakeProjectileItem("rangedweapons_mag_pistol.png"),
		visual_size = {x=0.15, y=0.15, z=0.25},
		collisionbox = {-0.075, -0.075, -0.075, 0.075, 0.075, 0.075},
	},
	ammo = {["group:9mm"]={max=15,use=1},["group:45acp"]={max=12,use=1}},
		pen_mult_mob = 1.0,
		pen_mult_node = 1.0,
		cooldown = 0.24,
		accuracy = 95,
		recoil = 35,
		damage = {fleshy=5,knockback = 5},
		velocity = 32,
		forceLossMult = 0.9,
		shootSound = {name="rw_pistol_b"},
		unloadSound = {name="rw_mag_out"},
	FullAuto = false,
	aim_zoom = 1.25,
	sneak_acc_mult = 3.0,
	mobility = 95,
	RW_anim = RWeapons_ex.commonAnims["pistol"],
	gun_icon = "rangedweapons_usp.png^rangedweapons_usp_mag.png",
	ReloadStages = {{texture = "rangedweapons_usp_rld.png",delay = 0.8,sound={name="rw_mag_in"}}},
	OnMagEmpty = function(player,itemstack)
		return RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG="rangedweapons_usp_rld.png"})
	end,
})
table.insert(craftRecs,{item="rw_ex_realguns:usp",recipe={{crMats.steel,6},{crMats.plastic,6},{crMats.meseFrag,4}} })

RWeapons_ex.RegisterGun("rw_ex_realguns:m1911",{
	wield_scale = {x=1.5,y=1.5,z=1.33},
	desc = "m1911",
	gunType = "pistol",
	crit = 4,
	inventory_image = "rangedweapons_m1911.png",
	durability = 400,
	eject_casing = true,
	muzzleFlash = {flashSize=3},
	MagDropProps = {
		wield_item = RWeapons_ex.MakeProjectileItem("rangedweapons_mag_pistol.png"),
		visual_size = {x=0.15, y=0.15, z=0.25},
		collisionbox = {-0.075, -0.075, -0.075, 0.075, 0.075, 0.075},
	},
	ammo = {["group:45acp"]={max=8,use=1}},
		pen_mult_mob = 1.05,
		pen_mult_node = 0.9,
		cooldown = 0.25,
		accuracy = 95,
		recoil = 50,
		damage = {fleshy=6,knockback = 8},
		velocity = 28,
		forceLossMult = 0.9,
		shootSound = {name="rw_pistol_b"},
		unloadSound = {name="rw_mag_out"},
	FullAuto = false,
	aim_zoom = 1.25,
	sneak_acc_mult = 3.0,
	mobility = 95,
	RW_anim = RWeapons_ex.commonAnims["pistol"],
	gun_icon = "rangedweapons_m1911.png",
	ReloadStages = {{texture = "rangedweapons_m1911_rld.png",delay = 0.7,sound={name="rw_mag_in"}}},
	OnMagEmpty = function(player,itemstack)
		return RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG="rangedweapons_m1911_rld.png"})
	end,
})
table.insert(craftRecs,{item="rw_ex_realguns:m1911",recipe={{crMats.iron,10},{crMats.wood,4},{crMats.meseFrag,8}} })

RWeapons_ex.RegisterGun("rw_ex_realguns:python",{
	wield_scale = {x=1.5,y=1.5,z=1.33},
	desc = "Python",
	gunType = "revolver",
	inventory_image = "rangedweapons_python.png",
	durability = 500,
	muzzleFlash = {flashSize=4,flashLength=8},
	ammo = {["group:357mag"]={max=6,use=1}},
		pen_mult_mob = 1.75,
		pen_mult_node = 1.5,
		cooldown = 0.5,
		accuracy = 95,
		recoil = 75,
		damage = {fleshy=10,knockback = 12},
		crit = 10,
		velocity = 60,
		forceLossMult = 0.8,
		shootSound = {name="rw_magnum"},
		unloadSound = {name="rw_mag_out"},
	FullAuto = false,
	storeCasing = true,
	aim_zoom = 1.25,
	sneak_acc_mult = 3.0,
	mobility = 93,
	gun_icon = "rangedweapons_python.png",
	IsSingleLoaded = true,
	SingleLoadDelay = 0.2,
	SingleLoadSound = {name="rw_shell_insert"},
	RW_anim = RWeapons_ex.commonAnims["revolver"],
	ReloadStages = {{texture = "rangedweapons_python_rld.png",delay = 0.4,sound={name="rw_mag_in"}}},
})
table.insert(craftRecs,{item="rw_ex_realguns:python",recipe={{crMats.stainlessSteel,8},{crMats.wood,8},{crMats.diamond,2}} })

RWeapons_ex.RegisterGun("rw_ex_realguns:44revolver",{
	wield_scale = {x=1.5,y=1.5,z=1.33},
	desc = ".44 Revolver",
	gunType = "revolver",
	inventory_image = "rangedweapons_44revolver.png",
	durability = 450,
	muzzleFlash = {flashSize=4,flashLength=8},
	ammo = {["group:44mag"]={max=6,use=1}},
		pen_mult_mob = 1.75,
		pen_mult_node = 1.5,
		cooldown = 0.5,
		accuracy = 95,
		recoil = 82,
		damage = {fleshy=11,knockback = 12},
		crit = 10,
		velocity = 56,
		forceLossMult = 0.8,
		shootSound = {name="rw_magnum"},
		unloadSound = {name="rw_mag_out"},
	FullAuto = false,
	storeCasing = true,
	aim_zoom = 1.25,
	sneak_acc_mult = 3.0,
	mobility = 92,
	gun_icon = "rangedweapons_44revolver.png",
	IsSingleLoaded = true,
	SingleLoadDelay = 0.2,
	SingleLoadSound = {name="rw_shell_insert"},
	RW_anim = RWeapons_ex.commonAnims["revolver"],
	ReloadStages = {{texture = "rangedweapons_44revolver_rld.png",delay = 0.4,sound={name="rw_mag_in"}}},
})
table.insert(craftRecs,{item="rw_ex_realguns:44revolver",recipe={{crMats.stainlessSteel,8},{crMats.gripPlastic,8},{crMats.diamond,2}} })

RWeapons_ex.RegisterGun("rw_ex_realguns:deagle",{
	wield_scale = {x=1.5,y=1.5,z=1.5},
	desc = "Desert Eagle",
	gunType = "pistol",
	crit = 7,
	inventory_image = "rangedweapons_deagle.png^rangedweapons_deagle_mag.png",
	init_image = "rangedweapons_deagle.png",
	durability = 350,
	eject_casing = true,
	muzzleFlash = {flashSize=5,flashLength=10},
	defaultOverlays = {
		["mag"]={img="rangedweapons_deagle_mag.png"},
	},
	MagDropProps = {
		wield_item = RWeapons_ex.MakeProjectileItem("rangedweapons_mag_pistol.png"),
		visual_size = {x=0.15, y=0.15, z=0.25},
		collisionbox = {-0.075, -0.075, -0.075, 0.075, 0.075, 0.075},
	},
	ammo = {["group:357mag"]={max=9,use=1},["group:44mag"]={max=8,use=1},["group:50ae"]={max=7,use=1}},
		pen_mult_mob = 1.9,
		pen_mult_node = 1.6,
		cooldown = 0.6,
		accuracy = 90,
		recoil = 85,
		damage = {fleshy=11,knockback = 13},
		velocity = 64,
		forceLossMult = 0.775,
		shootSound = {name="rw_magnum"},
		unloadSound = {name="rw_mag_out"},
	FullAuto = false,
	aim_zoom = 1.35,
	sneak_acc_mult = 3.0,
	mobility = 90,
	RW_anim = RWeapons_ex.commonAnims["magnum"],
	gun_icon = "rangedweapons_deagle.png^rangedweapons_deagle_mag.png",
	ReloadStages = {{texture = "rangedweapons_deagle_rld.png",delay = 0.8,sound={name="rw_mag_in"}}},
	OnMagEmpty = function(player,itemstack)
		return RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG="rangedweapons_deagle_rld.png"})
	end,
})
table.insert(craftRecs,{item="rw_ex_realguns:deagle",recipe={{crMats.stainlessSteel,12},{crMats.gripPlastic,8},{crMats.diamond,3}} })

RWeapons_ex.RegisterGun("rw_ex_realguns:tec9",{
	wield_scale = {x=1.5,y=1.5,z=1.5},
	desc = "Tec-9",
	gunType = "pistol",
	crit = 3,
	inventory_image = "rangedweapons_tec9.png^rangedweapons_tec9_mag.png",
	init_image = "rangedweapons_tec9.png",
	durability = 480,
	eject_casing = true,
	muzzleFlash = {flashSize=3},
	defaultOverlays = {
		["mag"]={img="rangedweapons_tec9_mag.png"},
	},
	MagDropProps = {
		wield_item = RWeapons_ex.MakeProjectileItem("rangedweapons_mag_smg.png"),
		visual_size = {x=0.15, y=0.15, z=0.25},
		collisionbox = {-0.075, -0.075, -0.075, 0.075, 0.075, 0.075},
	},
	ammo = {["group:9mm"]={max=36,use=1}},
		pen_mult_mob = 1.0,
		pen_mult_node = 1.0,
		cooldown = 0.10,
		accuracy = 80,
		recoil = 45,
		damage = {fleshy=3,knockback = 3},
		velocity = 30,
		forceLossMult = 0.95,
		shootSound = {name="rw_pistol_a"},
		unloadSound = {name="rw_mag_out"},
	FullAuto = false,
	aim_zoom = 1.25,
	mobility = 92,
	sneak_acc_mult = 3.0,
	RW_anim = RWeapons_ex.commonAnims["pistol"],
	gun_icon = "rangedweapons_tec9.png^rangedweapons_tec9_mag.png",
	ReloadStages = {{texture = "rangedweapons_tec9.png",delay = 0.75,sound={name="rw_mag_in"}}},
})
table.insert(craftRecs,{item="rw_ex_realguns:tec9",recipe={{crMats.iron,14},{crMats.gripPlastic,4},{crMats.meseFrag,2}} })





table.insert(RWeapons_ex.crafts_data["RealGuns"],RecsTab)