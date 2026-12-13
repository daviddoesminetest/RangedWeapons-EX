
local craftRecs = {}
local crMats = RWeapons_ex.global_craft_materials

RWeapons_ex.RegisterGun("rw_ex_powerguns:power_blaster",{
	wield_scale = {x=1.0,y=1.0,z=1.625},
	desc = "Power blaster",
	gunType = "power_pistol",
	PermitTier = 5,
	muzzleFlash = {flashSize=3,startTexture="rangedweapons_muzzle_flash_pwr_start.png",frontTexture="rangedweapons_muzzle_flash_pwr_front.png"},
	inventory_image = "rangedweapons_power_blaster.png",
	init_image = "rangedweapons_power_blaster.png",
	durability = 5000,
	ammo = {["battery"]={max=0,use=2} },
		pen_mult_mob = 10.0,
		pen_mult_node = 1.0,
		cooldown = 0.20,
		accuracy = 100,
		recoil = 0,
		damage = {fleshy=15,knockback = 1},
		velocity = 150,
		forceLossMult = 0.0,
		shootSound = {name="rw_powergun_a"},
		unloadSound = {name="rw_mag_out"},
	FullAuto = false,
	aim_zoom = 1.5,
	sneak_acc_mult = 3.0,
	gun_icon = "rangedweapons_power_blaster.png",
	RW_anim = RWeapons_ex.commonAnims["pwr_pistol"],
	ReloadStages = {{texture = "rangedweapons_power_blaster_rld.png",delay = 0.6,sound={name="rw_mag_in"}}},
	OnMagEmpty = function(player,itemstack)
		return RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG="rangedweapons_power_blaster_empty.png"})
	end,
})
table.insert(RWeapons_ex.crafts_data["PWRguns"][1].crafts,
{item="rw_ex_powerguns:power_blaster",recipe={
	{crMats.stainlessSteel,24},{crMats.gold,9},{crMats.uranium,1},{crMats.diamond,8}} 
})

RWeapons_ex.RegisterGun("rw_ex_powerguns:power_shotgun",{
	wield_scale = {x=2.0,y=2.0,z=1.625},
	desc = "Power Shotgun",
	gunType = "power_shotgun",
	muzzleFlash = {flashDist=0.925,flashHeight=-0.05,flashSide=-0.025,rndDiv = 400,flashSize=8,flashLength=6,startTexture="rangedweapons_muzzle_flash_pwr_start.png",frontTexture="rangedweapons_muzzle_flash_pwr_front.png"},
	PermitTier = 5,
	inventory_image = "rangedweapons_power_shotgun.png",
	init_image = "rangedweapons_power_shotgun.png",
	durability = 2500,
	ammo = {["battery"]={max=0,use=15} },
		pen_mult_mob = 10.0,
		pen_mult_node = 1.0,
		cooldown = 0.80,
		accuracy = 60,
		recoil = 0,
		damage = {fleshy=12,knockback = 1},
		velocity = 100,
		forceLossMult = 0.0,
		shootSound = {name="rw_powergun_a"},
		unloadSound = {name="rw_mag_out"},
		projMult = 8,
	FullAuto = false,
	aim_zoom = 1.25,
	sneak_acc_mult = 1.0,
	gun_icon = "rangedweapons_power_shotgun.png",
	RW_anim = RWeapons_ex.commonAnims["pwr_rifle_slow"],
	ReloadStages = {{texture = "rangedweapons_power_shotgun_rld.png",delay = 0.6,sound={name="rw_mag_in"}}},
	OnMagEmpty = function(player,itemstack)
		return RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG="rangedweapons_power_shotgun_empty.png"})
	end,
})
table.insert(RWeapons_ex.crafts_data["PWRguns"][1].crafts,
{item="rw_ex_powerguns:power_shotgun",recipe={
	{crMats.stainlessSteel,30},{crMats.gold,12},{crMats.uranium,2},{crMats.diamond,18}} 
})

RWeapons_ex.RegisterGun("rw_ex_powerguns:power_rifle",{
	wield_scale = {x=2.0,y=2.0,z=1.625},
	desc = "Power rifle",
	gunType = "power_machinegun",
	PermitTier = 5,
	muzzleFlash = {flashDist=0.875,flashHeight=-0.1,flashSide=0.125,rndDiv = 300,flashSize=2.0,startTexture="rangedweapons_muzzle_flash_pwr_start.png",frontTexture="rangedweapons_muzzle_flash_pwr_front.png"},
	inventory_image = "rangedweapons_power_rifle.png",
	init_image = "rangedweapons_power_rifle.png",
	durability = 10000,
	ammo = {["battery"]={max=0,use=3} },
		pen_mult_mob = 10.0,
		pen_mult_node = 1.0,
		cooldown = 0.10,
		accuracy = 100,
		recoil = 0,
		damage = {fleshy=18,knockback = 1},
		velocity = 200,
		forceLossMult = 0.0,
		shootSound = {name="rw_powergun_a"},
		unloadSound = {name="rw_mag_out"},
	FullAuto = true,
	aim_zoom = 2.0,
	sneak_acc_mult = 3.0,
	gun_icon = "rangedweapons_power_rifle.png",
	RW_anim = RWeapons_ex.commonAnims["pwr_rifle"],
	ReloadStages = {{texture = "rangedweapons_power_rifle_rld.png",delay = 0.6,sound={name="rw_mag_in"}}},
	OnMagEmpty = function(player,itemstack)
		return RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG="rangedweapons_power_rifle_empty.png"})
	end,
})
table.insert(RWeapons_ex.crafts_data["PWRguns"][1].crafts,
{item="rw_ex_powerguns:power_rifle",recipe={
	{crMats.stainlessSteel,36},{crMats.gold,18},{crMats.uranium,2},{crMats.diamond,15}} 
})

RWeapons_ex.RegisterGun("rw_ex_powerguns:shockball_launcher",{
	wield_scale = {x=2.0,y=2.0,z=1.625},
	desc = "Shockball launcher",
	gunType = "power_special",
	PermitTier = 5,
	muzzleFlash = {flashDist=0.925,flashHeight=-0.05,flashSide=-0.025,rndDiv = 400,flashSize=8,flashLength=6,startTexture="rangedweapons_muzzle_flash_pwr_start.png",frontTexture="rangedweapons_muzzle_flash_pwr_front.png",flashTime=0.2},
	inventory_image = "rangedweapons_shockball_launcher.png",
	init_image = "rangedweapons_shockball_launcher.png",
	durability = 2000,
	ammo = {["battery"]={max=0,use=20} },
		pen_mult_mob = 10.0,
		pen_mult_node = 1.0,
		cooldown = 2.0,
		accuracy = 100,
		recoil = 0,
		velocity = 5,
		forceLossMult = 0.0,
		shootSound = {name="rw_powergun_a"},
		unloadSound = {name="rw_mag_out"},
		IgnoreEnts = true,
		OnProjStep = {name = "damageCheck", func = function(proj,dtime)
			if proj.HitTargets == nil then proj.HitTargets={} end
				local pos = proj.object:get_pos()
				if pos then
				for zapped in core.objects_inside_radius(pos, 2.5) do 
		if (proj.HitTargets[zapped]==nil or proj.HitTargets[zapped] < os.clock() ) and ((zapped:get_luaentity() and not RWeapons_ex.ExcludedEntities[zapped:get_luaentity().name]) or ((not zapped:get_luaentity()) and zapped ~= proj.owner)) then
		proj.HitTargets[zapped] = os.clock() + 0.1
		zapped:punch(proj.owner or zapped, 1.0, {full_punch_interval = 1.0,damage_groups = {fleshy = 3,knockback=2} }, nil)
		end
				end
				end
		end},
		ShotEntInitProps = {
			glow = 100,
			visual="sprite",
			textures = {"rangedweapons_shockball.png"},
			visual_size = {x=3.0,y=3.0,z=3.0},
		},
		visual_size = {x=0.075, y=1.0, z= 7.5},
	NoVelocityStretch = true,
	extra_desc = core.colorize("#aaffaa","Launches a ball of electicity,\nthat deals 4 damage every 0.1sec,\nto nearby entities."),
	FullAuto = false,
	aim_zoom = 1.5,
	sneak_acc_mult = 3.0,
	gun_icon = "rangedweapons_shockball_launcher.png",
	RW_anim = RWeapons_ex.commonAnims["pwr_rifle_slow"],
	ReloadStages = {{texture = "rangedweapons_shockball_launcher_rld.png",delay = 0.6,sound={name="rw_mag_in"}}},
	OnMagEmpty = function(player,itemstack)
		return RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG="rangedweapons_shockball_launcher_empty.png"})
	end,
})

table.insert(RWeapons_ex.crafts_data["PWRguns"][1].crafts,
{item="rw_ex_powerguns:shockball_launcher",recipe={
	{crMats.stainlessSteel,24},{crMats.gold,36},{crMats.copper,8},{crMats.uranium,3},{crMats.diamond,20}} 
})

RWeapons_ex.RegisterGun("rw_ex_powerguns:force_gun",{
	wield_scale = {x=2.0,y=2.0,z=1.625},
	desc = "Force Gun",
	gunType = "power_utility",
	PermitTier = 5,
	inventory_image = "rangedweapons_force_gun.png",
	init_image = "rangedweapons_force_gun.png",
	durability = 7500,
	ammo = {["battery"]={max=0,use=10} },
		ColNodes = {},
		ColNodeGroups = {},
		pen_mult_mob = 0.01,
		pen_mult_node = 0.01,
		cooldown = 0.2,
		accuracy = 100,
		recoil = 0,
		velocity = 50,
		forceLossMult = 0.0,
		shootSound = {name="rw_powergun_a"},
		unloadSound = {name="rw_mag_out"},
		NoDamage = true,
		visual_size = {x=0.075, y=1.0, z= 7.5},
		OnForceDepleted = function(reason,proj)
			local pPos = proj.object:get_pos() 
			RWeapons_ex.MakeForcePush(pPos,{})
		end,
		ShotEntInitProps = {
			glow = 100,
			visual="sprite",
			textures = {"rangedweapons_force_bullet.png"},
			visual_size = {x=1.0,y=1.0,z=1.0},
		},
	NoVelocityStretch = true,
	extra_desc = core.colorize("#aaffaa","Projectile causes AOE Blast,\nthat pushes entities away,\ninstead of dealing damage."),
	FullAuto = false,
	aim_zoom = 1.5,
	sneak_acc_mult = 3.0,
	groups = {tool=1,rw_utility = 1},
	gun_icon = "rangedweapons_force_gun.png",
	ReloadStages = {{texture = "rangedweapons_force_gun_rld.png",delay = 0.6,sound={name="rw_mag_in"}}},
	RW_anim = RWeapons_ex.commonAnims["pwr_rifle"],
	OnMagEmpty = function(player,itemstack)
		return RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG="rangedweapons_force_gun_empty.png"})
	end,
})
table.insert(RWeapons_ex.crafts_data["PWRguns"][1].crafts,
{item="rw_ex_powerguns:force_gun",recipe={
	{crMats.stainlessSteel,36},{crMats.gold,18},{crMats.uranium,3},{crMats.diamond,16}} 
})

