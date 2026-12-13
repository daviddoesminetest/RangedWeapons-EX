local RecsTab = {name="Machineguns",icon="rw_ex_realguns:m60",crafts={}}
local craftRecs = RecsTab.crafts
local crMats = RWeapons_ex.global_craft_materials

RWeapons_ex.RegisterGun("rw_ex_realguns:rpk",{
	wield_scale = {x=3.0,y=3.0,z=1.5},
	desc = "RPK",
	gunType = "machine_gun",
	PermitTier = 3,
	inventory_image = "rangedweapons_rpk.png^rangedweapons_rpk_mag.png",
	init_image = "rangedweapons_rpk.png",
	durability = 1500,
	crit = 8,
	eject_casing = true,
	muzzleFlash = {flashDist=1.0,flashHeight=0.025,flashSide=0.075,rndDiv = 200,flashSize=1.75},
	MagDropProps = {
		wield_item = RWeapons_ex.MakeProjectileItem("rangedweapons_mag_drum.png"),
		visual_size = {x=0.2, y=0.2, z=0.5},
		collisionbox = {-0.075, -0.075, -0.075, 0.075, 0.075, 0.075},
	},
	defaultOverlays = {
		["mag"]={img="rangedweapons_rpk_mag.png"},
	},
	ammo = {["group:7.62mm"]={max=75,use=1}},
		pen_mult_mob = 2.25,
		pen_mult_node = 1.6,
	cooldown = 0.1,
	mobility = 80,
	accuracy = 88,
	recoil = 25,
	damage = {fleshy=5,knockback = 10},
		shootSound = {name="rw_rifle_a"},
		unloadSound = {name="rw_mag_out"},
	velocity = 64,
	forceLossMult = 0.7,
	FullAuto = true,
	aim_zoom = 1.75,
	sneak_acc_mult = 3.0,
	RW_anim = RWeapons_ex.commonAnims["rifle"],
	gun_icon = "rangedweapons_rpk.png^rangedweapons_rpk_mag.png",
	ReloadStages = {{texture = "rangedweapons_rpk.png",delay = 2.0,sound={name="rw_mag_in"}}},
})
table.insert(craftRecs,{item="rw_ex_realguns:rpk",recipe={{crMats.iron,36},{crMats.wood,20},{crMats.diamond,4}} })

RWeapons_ex.RegisterGun("rw_ex_realguns:m60",{
	wield_scale = {x=3.0,y=3.0,z=1.5},
	desc = "M60",
	gunType = "machine_gun",
	PermitTier = 3,
	inventory_image = "rangedweapons_m60.png^rangedweapons_m60_mag.png",
	init_image = "rangedweapons_m60.png",
	durability = 1200,
	eject_casing = true,
	muzzleFlash = {flashDist=1.0,flashHeight=0.05,flashSide=0.075,rndDiv = 200,flashSize=2.0},
	MagDropProps = {
		wield_item = RWeapons_ex.MakeProjectileItem("rangedweapons_mag_green_box.png"),
		visual_size = {x=0.35, y=0.35, z=0.7},
		collisionbox = {-0.075, -0.075, -0.075, 0.075, 0.075, 0.075},
	},
	defaultOverlays = {
		["mag"]={img="rangedweapons_m60_mag.png"},
	},
	ammo = {["group:7.62mm"]={max=100,use=1}},
		pen_mult_mob = 2.4,
		pen_mult_node = 1.75,
	crit = 9,
	mobility = 70,
	cooldown = 0.1,
	accuracy = 80,
	recoil = 20,
	damage = {fleshy=6,knockback = 10},
		shootSound = {name="rw_machinegun_a"},
		unloadSound = {name="rw_rifle_reload_a"},
	velocity = 69,
	forceLossMult = 0.5,
	FullAuto = true,
	aim_zoom = 2.0,
	sneak_acc_mult = 6.0,
	RW_anim = RWeapons_ex.commonAnims["rifle"],
	gun_icon = "rangedweapons_m60.png^rangedweapons_m60_mag.png",
	ReloadStages = {{texture = "rangedweapons_m60.png",delay = 2.5,sound={name="rw_mag_in"}}},
})
table.insert(craftRecs,{item="rw_ex_realguns:m60",recipe={{crMats.steel,30},{crMats.gripPlastic,16},{crMats.diamond,8}} })

table.insert(RWeapons_ex.crafts_data["RealGuns"],RecsTab)
