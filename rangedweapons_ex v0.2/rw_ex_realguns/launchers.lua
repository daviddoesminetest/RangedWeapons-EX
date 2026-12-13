local RecsTab = {name="Launchers",icon="rw_ex_realguns:rpg",crafts={}}
local craftRecs = RecsTab.crafts
local crMats = RWeapons_ex.global_craft_materials

RWeapons_ex.RegisterGun("rw_ex_realguns:rpg",{
	wield_scale = {x=2.5,y=2.5,z=3.0},
	desc = "RPG-7",
	gunType = "rocket_launcher",
	PermitTier = 4,
	inventory_image = "rangedweapons_rpg.png",
	init_image = "rangedweapons_rpg.png",
	durability = 200,
	use_ammo_behind = true,
	muzzleFlash = {flashDist=1.0,flashHeight=-0.05,flashSide=-0.025,rndDiv = 400,flashSize=5,flashLength=0,startTexture = "rw_puff.png",flashTime=0.325},
	ammo = {["group:rocket"]={max=1,use=1}},
		pen_mult_mob = 0.25,
		pen_mult_node = 0.25,
	cooldown = 2.0,
	accuracy = 75,
	recoil = 90,
	damage = {fleshy=15,knockback = 5},
		shootSound = {name="rw_rifle_a"},
		unloadSound = {name="rw_rifle_reload_b"},
	velocity = 30,
	mobility = 65,
	forceLossMult = 0.25,
	aim_zoom = 1.75,
	sneak_acc_mult = 5.0,
	RW_anim = RWeapons_ex.commonAnims["slow_rifle"],
	gun_icon = "rangedweapons_rpg.png",
	ReloadStages = {{texture = "rangedweapons_rpg.png",delay = 1.25,sound={name="rw_shell_insert"}}},
	OnMagEmpty = function(player,itemstack)
		local meta = itemstack:get_meta()
		meta:set_string("behind_img","")
		return RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG="rangedweapons_rpg.png"})
	end,
})
table.insert(craftRecs,{item="rw_ex_realguns:rpg",recipe={{crMats.iron,48},{crMats.wood,16},{crMats.diamond,18}} })

RWeapons_ex.RegisterGun("rw_ex_realguns:bazooka",{
	wield_scale = {x=2.5,y=2.5,z=3.0},
	desc = "Bazooka",
	gunType = "rocket_launcher",
	PermitTier = 4,
	inventory_image = "rangedweapons_bazooka.png",
	init_image = "rangedweapons_bazooka.png",
	durability = 160,
	use_ammo_behind = true,
	muzzleFlash = {flashDist=1.0,flashHeight=-0.05,flashSide=-0.025,rndDiv = 400,flashSize=5,flashLength=0,startTexture = "rw_puff.png",flashTime=0.325},
	ammo = {["group:rocket"]={max=1,use=1}},
		pen_mult_mob = 0.25,
		pen_mult_node = 0.25,
	cooldown = 2.0,
	accuracy = 70,
	recoil = 90,
	damage = {fleshy=12,knockback = 5},
		shootSound = {name="rw_rifle_a"},
		unloadSound = {name="rw_rifle_reload_b"},
	velocity = 25,
	forceLossMult = 0.5,
	aim_zoom = 1.75,
	sneak_acc_mult = 5.0,
	RW_anim = RWeapons_ex.commonAnims["slow_rifle"],
	mobility = 70,
	gun_icon = "rangedweapons_bazooka.png",
	ReloadStages = {{texture = "rangedweapons_bazooka.png",delay = 1.25,sound={name="rw_shell_insert"}}},
	OnMagEmpty = function(player,itemstack)
		local meta = itemstack:get_meta()
		meta:set_string("behind_img","")
		return RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG="rangedweapons_bazooka.png"})
	end,
})
table.insert(craftRecs,{item="rw_ex_realguns:bazooka",recipe={{crMats.iron,56},{crMats.diamond,12}} })


RWeapons_ex.RegisterGun("rw_ex_realguns:m79",{
	wield_scale = {x=2.125,y=2.125,z=2.5},
	desc = "M79",
	gunType = "grenade_launcher",
	PermitTier = 4,
	inventory_image = "rangedweapons_m79.png",
	init_image = "rangedweapons_m79.png",
	durability = 250,
	muzzleFlash = {flashDist=1.0,flashHeight=-0.05,flashSide=-0.025,rndDiv = 400,flashSize=5,flashLength=0,startTexture = "rw_puff.png",flashTime=0.325},
	ammo = {["group:40mm"]={max=1,use=1}},
		pen_mult_mob = 0.25,
		pen_mult_node = 0.25,
	cooldown = 1.5,
	accuracy = 80,
	recoil = 90,
	damage = {fleshy=8,knockback = 4},
		shootSound = {name="rw_rifle_a"},
		unloadSound = {name="rw_rifle_reload_b"},
	velocity = 20,
	mobility = 85,
	forceLossMult = 1.0,
	storeCasing = true,
	aim_zoom = 1.25,
	sneak_acc_mult = 5.0,
	RW_anim = RWeapons_ex.commonAnims["slow_rifle"],
	gun_icon = "rangedweapons_m79.png",
	ReloadStages = {{texture = "rangedweapons_m79_rld.png",delay = 1.0,sound={name="rw_shell_insert"}}},
})
table.insert(craftRecs,{item="rw_ex_realguns:m79",recipe={{crMats.iron,32},{crMats.wood,10},{crMats.diamond,8}} })

RWeapons_ex.RegisterGun("rw_ex_realguns:milkor",{
	wield_scale = {x=2.125,y=2.125,z=2.5},
	desc = "Milkor MGL",
	gunType = "grenade_launcher",
	PermitTier = 4,
	inventory_image = "rangedweapons_milkor.png",
	init_image = "rangedweapons_milkor.png",
	durability = 300,
	muzzleFlash = {flashDist=1.0,flashHeight=-0.05,flashSide=-0.025,rndDiv = 400,flashSize=5,flashLength=0,startTexture = "rw_puff.png",flashTime=0.325},
	ammo = {["group:40mm"]={max=6,use=1}},
		pen_mult_mob = 0.25,
		pen_mult_node = 0.25,
	cooldown = 1.0,
	accuracy = 84,
	recoil = 90,
	damage = {fleshy=9,knockback = 4},
		shootSound = {name="rw_rifle_a"},
		unloadSound = {name="rw_rifle_reload_b"},
	velocity = 30,
	mobility = 80,
	forceLossMult = 1.0,
	storeCasing = true,
	aim_zoom = 1.25,
	sneak_acc_mult = 5.0,
	gun_icon = "rangedweapons_milkor.png",
	IsSingleLoaded = true,
	SingleLoadDelay = 0.4,
	RW_anim = RWeapons_ex.commonAnims["slow_rifle"],
	SingleLoadSound = {name="rw_shell_insert"},
	ReloadStages = {{texture = "rangedweapons_milkor_rld.png",delay = 1.0,sound={name="rw_shell_insert"}}},
})
table.insert(craftRecs,{item="rw_ex_realguns:milkor",recipe={{crMats.iron,40},{crMats.gripPlastic,12},{crMats.diamond,10}} })

table.insert(RWeapons_ex.crafts_data["RealGuns"],RecsTab)