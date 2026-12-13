local HeGrenadeFunc = function(pos,proj)
	if proj.explTimer == nil then
		proj.object:set_properties({
			physical = false,
			textures = {"rangedweapons_he_grenade_texture_nospoon.png"},
		})
		if proj.lastpos then
		local lPos = proj.lastpos
		local spoon = core.add_entity({x=lPos.x,y=lPos.y+0.2,z=lPos.z},"rangedweapons_ex_api:casing")
		local s_luaEnt = spoon:get_luaentity()
		spoon:set_properties({wield_item = RWeapons_ex.MakeProjectileItem("rangedweapons_he_grenade_spoon.png")})
		spoon:add_velocity({x=math.random(15,15)/10,y=math.random(50,75)/10,z=math.random(15,15)/10})
		spoon:set_acceleration({x=0,y=-10,z=0})
		s_luaEnt.MaxLifeTime = 3
		s_luaEnt.canBounce = true 
		s_luaEnt.lastpos = lPos
		s_luaEnt.RotDir = {x=(math.random(-100,100)*2)/20,y=(math.random(-100,100)*2)/20,z=(math.random(-500,500)*2)/20}
		end

		proj.explTimer = 0
		proj.life_timer = 1
		if proj.StepFuncs==nil then proj.StepFuncs = {} end
			proj.StepFuncs["kaboom"] = function(proj,dtime)
				proj.explTimer = proj.explTimer + dtime
				if proj.explTimer >= 2 then
	RWeapons_ex.MakeExplosion(proj.object:get_pos(),{power=4,range=7,causer = proj.owner,damage = {fleshy=24,knockback=28} })
	proj.object:remove()
				end
			end
	end
end


core.register_craftitem("rw_ex_throwables:he_grenade", {
	description = "HE grenade",
	wield_scale = {x=1.0,y=1.0,z=2.0},
	inventory_image = "rangedweapons_he_grenade.png",
	RW_EX_crosshair = "rangedweapons_crosshair.png",
	RW_EX_sneakAccuracy_mult = 2,
	RotDir = {x=0,y=0,z=-8},
	ranged_capabilities = {
		PermitTier = 4,
		OnNodeCol = HeGrenadeFunc,
		OnEntCol = function(pos,proj,obj) HeGrenadeFunc(pos,proj) end,
		OnStep = function(proj,dtime)
			if proj.force and proj.force < 20 then
				proj.object:set_properties({physical=true})
				proj.StepFuncs["default"] = nil
				if proj.object:get_pos() then
					HeGrenadeFunc(proj.object:get_pos(),proj)
				end
			end
		end,
		ColNodes = {},
		ColNodeGroups = {
			["rw_pass_proj"]=RWeapons_ex.ColNodeGroups["rw_pass_proj"],
			["water"]=RWeapons_ex.ColNodeGroups["water"],
			["plant"]=RWeapons_ex.ColNodeGroups["plant"],
			["double_plant"]=RWeapons_ex.ColNodeGroups["plant"],
			["flora"]=RWeapons_ex.ColNodeGroups["plant"],
		},
		ricochet = {excludedGroups = {["rw_pass_proj"]=true,["water"]=true,["plant"]=true,["double_plant"]=true,["flora"]=true},excludedNodes = {["default:glass"]=true},forceLoss = 0.2,mobForceLoss = 0.4},
		damage = {fleshy=3,knockback = 10},
		velocity = 30,
		recoil = 35,
		accuracy = 90,
		cooldown = 0.2,
		chargeTime = 0.5,
		pen_mult_mob = 1.0,
		pen_mult_node = 0.75,
		forceSurvive = true,
		forceLoss = 100,
		ShotEntInitProps = {
			visual="mesh",
			textures = {"rangedweapons_he_grenade_texture_nopin.png"},
			mesh="rw_grenade.obj",
			visual_size = {x=4.0, y=4.0, z=4.0},
			collisionbox = {-0.175, -0.175, -0.175, 0.175, 0.175, 0.175},
		},
	},
	ResetImage = true,
	on_use = function(itemstack, player, pointed_thing)
	RWeapons_ex.EjectCasing(player,"rangedweapons_ex_api:magazine",{rotate = 0.25,ejectDir=0.25,ejectDist=0.5,canBounce=true,
		CasingEntInitProps={
			wield_item = RWeapons_ex.MakeProjectileItem("rangedweapons_he_grenade_pin.png"),
			visual_size = {x=0.325, y=0.325, z=0.175},
			collisionbox = {-0.0625, -0.0625, -0.0625, 0.0625, 0.0625, 0.0625},
		}
	})
		core.sound_play("rw_shell_insert",{object = player, gain = 0.5, pitch = 0.9 + (math.random(0,20)/100),max_hear_distance = 24}, true) 
		local meta = itemstack:get_meta()
		meta:set_string("inventory_image","rangedweapons_he_grenade_nopin.png")
		RWeapons_ex.YeetUse(itemstack, player, pointed_thing)
		return itemstack
	end,
	stack_max = 16,
	groups = {["rw_throwable"]=1}
})