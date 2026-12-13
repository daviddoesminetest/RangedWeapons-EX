local rSettings_a_rec = RWeapons_ex.settings.AmmoRecycling
local rSettings_gunHud = RWeapons_ex.settings.GunHud
local rSettings_gunAmmoDisp = RWeapons_ex.settings.GunAmmoDisp
local rSettings_gunDur = RWeapons_ex.settings.UseDurability
local rSettings_ArmAnim = RWeapons_ex.settings.ArmAnim
local rSettings_PureRC = RWeapons_ex.settings.PureRC
local rSettings_PartiCasings = RWeapons_ex.settings.PartiCasings
local rSettings_MuzzleFlash = RWeapons_ex.settings.MuzzleFlash

core.register_tool("rangedweapons_ex_api:bullet_proj_item", {
	wield_scale = {x=1.0,y=1.0,z=0.6},
	inventory_image = "rangedweapons_bulletshot.png",
})
core.register_tool("rangedweapons_ex_api:bullet_res_item", {
	wield_scale = {x=0.75,y=0.75,z=1.33},
	inventory_image = "rangedweapons_bullet_residue.png",
})
RWeapons_ex.GetRangedCaps = function(player)
	local pName = player:get_player_name()
	local caps = (RWeapons_ex.LastWield[pName] and RWeapons_ex.LastWield[pName].stats) or {}
	return caps
end


---
--- accuracy and recoil stuff
---

RWeapons_ex.CalcInaccuracy = function(player)
	local pName = player:get_player_name()
	local inaccuracy = 0
	local wieldGun = player:get_wielded_item()
	local gunCaps = RWeapons_ex.GetRangedCaps(player)

if gunCaps.accuracy then
	local gACC = gunCaps.accuracy

inaccuracy = 100 - gACC

	if gunCaps.AccMult and gunCaps.AccMult>0 then
		 inaccuracy = inaccuracy/gunCaps.AccMult	
	end

	if RWeapons_ex.Sneaking[pName] and wieldGun:get_definition().RW_EX_sneakAccuracy_mult then
	inaccuracy = inaccuracy/wieldGun:get_definition().RW_EX_sneakAccuracy_mult end

end
return inaccuracy
end

RWeapons_ex.AddRecoil = function(player,recoil)
	local pName = player:get_player_name()
	RWeapons_ex.Recoils[pName]=RWeapons_ex.Recoils[pName]+recoil
	if RWeapons_ex.Recoils[pName]> 100 then RWeapons_ex.Recoils[pName]=100 end
	if RWeapons_ex.Recoils[pName]< 0 then RWeapons_ex.Recoils[pName]=0 end	
local inaccuracy = RWeapons_ex.CalcInaccuracy(player)

if RWeapons_ex.gunCrosshairs[pName] then
player:hud_change(RWeapons_ex.gunCrosshairs[pName], "scale", {x=(0.5*(1+(inaccuracy*0.0375)) )*(1+(RWeapons_ex.Recoils[pName]/100)),y=(0.5*(1+(inaccuracy*0.0375)) )*(1+(RWeapons_ex.Recoils[pName]/100))})
end

end

---
--- UI stuff
---

function RWeapons_ex.AddHitMarker(player,params)
	local pName = player:get_player_name()
	if RWeapons_ex.HitMarkers[pName]==nil then RWeapons_ex.HitMarkers[pName] = {} end

	if RWeapons_ex.HitMarkers[pName].image then
		player:hud_remove(RWeapons_ex.HitMarkers[pName].image)
	end
	
	RWeapons_ex.HitMarkers[pName].image = 
	player:hud_add({
	type = "image",
	name = "hitmarker",
	text = params.image or "rangedweapons_hitmarker.png",
	scale = {x = 1, y = 1},
	position = {x = 0.5, y = 0.5},
	offset = {x = 0, y = 0},
	alignment = {x = 0, y = 0},
	})
	if RWeapons_ex.HitMarkers[pName].time == nil or RWeapons_ex.HitMarkers[pName].time < os.clock() then
		RWeapons_ex.AddPlayerStep(player,"hitMarker",
			function(player,dtime)
				if RWeapons_ex.HitMarkers[pName].time and RWeapons_ex.HitMarkers[pName].time < os.clock() then
					player:hud_remove(RWeapons_ex.HitMarkers[pName].image)
					RWeapons_ex.HitMarkers[pName].image = nil
					RWeapons_ex.RemovePlayerStep(player,"hitMarker")
				end
			end)
	end
	RWeapons_ex.HitMarkers[pName].time = os.clock() + 0.2
end


function RWeapons_ex.AddOrSetGunCrosshair(player)
	local playerName = player:get_player_name()
	local ItemName = player:get_wielded_item():get_name()
	----set gun crosshair
	if RWeapons_ex.gunCrosshairs[playerName] then
		if core.registered_items[ItemName].RW_EX_crosshair then

		player:hud_change(RWeapons_ex.gunCrosshairs[playerName], "text", core.registered_items[ItemName].RW_EX_crosshair)
		RWeapons_ex.AddRecoil(player,0)
		else
		player:hud_change(RWeapons_ex.gunCrosshairs[playerName], "text", "rangedweapons_invis.png")
		end
	end
	-----
end




function RWeapons_ex.AddOrSetGunIcon(player)
local ItemName = player:get_wielded_item():get_name()
local playerName = player:get_player_name()
if ItemName and core.registered_items[ItemName] then

	----set gun UI icon
	local tGun = core.registered_items[ItemName]
	local tGunIcon = tGun.RW_EX_gunIcon
	if RWeapons_ex.gunIcons[playerName] then
		if tGunIcon then
		player:hud_change(RWeapons_ex.gunIcons[playerName], "text", tGunIcon)
		RWeapons_ex.UpdateAmmoCount(player,RWeapons_ex.GetGunAmmo(player:get_wielded_item()).count)
		else
			player:hud_remove(RWeapons_ex.gunIcons[playerName])
			RWeapons_ex.gunIcons[playerName] = nil
			player:hud_remove(RWeapons_ex.playerAmmos[playerName])
			RWeapons_ex.playerAmmos[playerName] = nil
		end
	else
		local AmmoIcon = "rangedweapons_invis.png"
		local AmmoResCount = 0
		local gotAmmo = RWeapons_ex.GetGunAmmo(player:get_wielded_item())
		local bestAmmo = {}

			if tGun.NoLoadedAmmo then
				bestAmmo = RWeapons_ex.GetFirstAmmo(player,tGun.ammo,1)
			else
				bestAmmo = RWeapons_ex.FindBestAmmo(RWeapons_ex.GetSuitableAmmo(player,tGun.ammo))
			end

		if gotAmmo and gotAmmo.name ~= "" and core.registered_items[gotAmmo.name] then
			AmmoIcon = core.registered_items[gotAmmo.name].inventory_image
			AmmoResCount = RWeapons_ex.CountItem(player,gotAmmo.name)
		else
			if bestAmmo.name then
				AmmoIcon = RWeapons_ex.SpecialAmmoIcons[bestAmmo.name] or (core.registered_items[bestAmmo.name] and core.registered_items[bestAmmo.name].inventory_image) or "rangedweapons_invis.png"
				AmmoResCount = bestAmmo.count
			end
		end
		local gOff = RWeapons_ex.gunIconOffset
		local gPos = RWeapons_ex.gunIconPosition


		RWeapons_ex.gunIcons[playerName] = player:hud_add({
			type = "image",
			name = "gun_hud_icon",
			text = tGunIcon,
			scale = {x = 4, y = 4},
			position = gPos,
			offset = gOff,
			alignment = {x = 0, y = 0}
		})
		RWeapons_ex.playerAmmoRes[playerName] = 
			player:hud_add({
			type = "text",
			size = {x=2.0, y=2.0},
			position = gPos,
			offset = {x=gOff.x-28,y=gOff.y+88},
			name = "AmmoRes",
			number = 0xFFFFFF,
			text = AmmoResCount
		})
		if not tGun.NoLoadedAmmo then
		RWeapons_ex.playerAmmos[playerName] = 
			player:hud_add({
			type = "text",
			size = {x=2.0, y=2.0},
			position = gPos,
			offset = {x=gOff.x+52,y=gOff.y+88},
			name = "AmmoLeft",
			number = 0x999999,
			text = RWeapons_ex.GetGunAmmo(player:get_wielded_item()).count,
		})
		end
		if AmmoIcon then
		RWeapons_ex.ammoIcons[playerName] = player:hud_add({
			type = "image",
			name = "gun_hud_icon",
			text = AmmoIcon,
			scale = {x = 2, y = 2},
			position = gPos,
			offset = {x=gOff.x-88,y=gOff.y+88},
		})
		end
	end

end
end

function RWeapons_ex.GetGunAmmo(itemstack)
	local meta = itemstack:get_meta()
return {count = meta:get_int("AmmoLeft"),name = meta:get_string("AmmoName"),max = meta:get_int("AmmoMax")}
end

function RWeapons_ex.UpdateAmmoCount(player,count) if RWeapons_ex.playerAmmos[player:get_player_name()] then player:hud_change(RWeapons_ex.playerAmmos[player:get_player_name()], "text", count) end end

function RWeapons_ex.UpdateStackAmmoCount(itemstack,player,count) 
if RWeapons_ex.playerAmmos[player:get_player_name()] then player:hud_change(RWeapons_ex.playerAmmos[player:get_player_name()], "text", count) end 
	local meta = itemstack:get_meta()
	if meta:get_int("AmmoMax")>0 then
		meta:set_int("count_alignment",5)
		meta:set_string("count_meta",meta:get_int("AmmoLeft").."/"..meta:get_int("AmmoMax"))
	end
	return itemstack
end


function RWeapons_ex.UpdateAmmoRes(player,count,itemName) 
	if RWeapons_ex.playerAmmoRes[player:get_player_name()] then 
	player:hud_change(RWeapons_ex.playerAmmoRes[player:get_player_name()], "text", count) 
	end 
		local AmmoIcon = "rangedweapons_invis.png"
						
		if RWeapons_ex.SpecialAmmoIcons[itemName] then
			AmmoIcon = RWeapons_ex.SpecialAmmoIcons[itemName]
		else
			if itemName ~= "" and core.registered_items[itemName] and core.registered_items[itemName].inventory_image then
			AmmoIcon = core.registered_items[itemName].inventory_image
			end
		end
		if RWeapons_ex.ammoIcons[player:get_player_name()] then
		player:hud_change(RWeapons_ex.ammoIcons[player:get_player_name()], "text", AmmoIcon) 
		end

end

function RWeapons_ex.RemoveGunIcon(player)
	local playerName = player:get_player_name()
	if RWeapons_ex.gunCrosshairs[playerName] then
		player:hud_change(RWeapons_ex.gunCrosshairs[playerName], "text", "rangedweapons_invis.png")
	end
	if RWeapons_ex.gunIcons[playerName] then
		player:hud_remove(RWeapons_ex.gunIcons[playerName])
		RWeapons_ex.gunIcons[playerName] = nil
		player:hud_remove(RWeapons_ex.playerAmmoRes[playerName])
		RWeapons_ex.playerAmmoRes[playerName] = nil
			if RWeapons_ex.playerAmmos[playerName] then
			player:hud_remove(RWeapons_ex.playerAmmos[playerName])
			RWeapons_ex.playerAmmos[playerName] = nil
			end
		
		if RWeapons_ex.ammoIcons[playerName] then
			player:hud_remove(RWeapons_ex.ammoIcons[playerName])
			RWeapons_ex.ammoIcons[playerName] = nil
		end
	end
end


---
--- animation stuff
---

-- 
local mDeg = math.deg
--local mAbs = math.abs

function RWeapons_ex.BoneParms_RightArm(params)
 return {
	position = {vec={x=-3.0,y=5.25,z=1},absolute=true},
	rotation = {vec={x = math.rad(params.ldeg - 90), y = -0.15, z = 0},absolute=true,interpolation=0.1},
}
end
function RWeapons_ex.BoneParms_LeftArm(params)
return {
	position = {vec={x=2.5 - params.dir.y*0.5,y=4.75 + params.dir.y*1.5,z=math.abs(params.dir.y)*-1.5},absolute=true},
	rotation = {vec={x = math.rad(params.ldeg*1.5 - 90),y = math.rad(45), z = math.rad(params.ldeg)},absolute=true,interpolation=0.1},
}
end




function RWeapons_ex.HandleAnim(player,dtime)

	local pName = player:get_player_name()
	local currAnim = RWeapons_ex.PlayerAnims[pName]
	
	if currAnim and currAnim.params[currAnim.name] and os.clock() > currAnim.timer then
		local playedAnim = currAnim.params[currAnim.name]
	
	local animIdx = currAnim.step
	local ldeg = -mDeg(player:get_look_vertical())*0.875
	local dir = player:get_look_dir()

	local BoneOvers = {
		["Arm_Right"] = RWeapons_ex.BoneParms_RightArm({ldeg=ldeg,dir=dir}),
		["Arm_Left"] = RWeapons_ex.BoneParms_LeftArm({ldeg=ldeg,dir=dir}),
	}

	local InitOV_r = RWeapons_ex.BoneParms_RightArm({ldeg=ldeg,dir=dir})
	local InitOV_l = RWeapons_ex.BoneParms_LeftArm({ldeg=ldeg,dir=dir})



	if playedAnim.steps then

	if currAnim.step > #playedAnim.steps then
		if playedAnim.endAction == "repeat" then currAnim.step = 1 end
		if playedAnim.endAction == "finish" then RWeapons_ex.SetAnim(player,{keepOverride=currAnim.keepOverride, name=currAnim.aftername or "idle"}) end
		if playedAnim.endAction == "stretch" then currAnim.step = #playedAnim.steps end
		return
	end
		local pAnimStep = playedAnim.steps[animIdx]
		local tMult = currAnim.timerMult
		currAnim.timer = os.clock() + (pAnimStep.duration * tMult)

		for _,anBone in pairs(BoneOvers) do
		if pAnimStep[_] then
			local aRot = pAnimStep[_].rot
			if pAnimStep[_].NoPointing then BoneOvers[_].rotation.vec = {x=math.rad(180),y=0,z=0} end 
			if pAnimStep[_].NotAbsolute then BoneOvers[_].rotation.absolute = false end 
			if aRot then
				local rVec = BoneOvers[_].rotation.vec
				rVec.x = rVec.x + math.rad(math.random(aRot.x[1],aRot.x[2]))
				rVec.y = rVec.y + math.rad(math.random(aRot.y[1],aRot.y[2]))
				rVec.z = rVec.z + math.rad(math.random(aRot.z[1],aRot.z[2]))
			end
			BoneOvers[_].rotation.interpolation = (pAnimStep.duration * tMult)

			local aPos=pAnimStep[_].pos or {x={0,0},y={0,0},z={0,0}}
				local pVec = BoneOvers[_].position.vec
				local mrY=math.random(aPos.y[1],aPos.y[2])
				local mrZ=math.random(aPos.z[1],aPos.z[2])
				pVec.x = pVec.x + math.random(aPos.x[1],aPos.x[2])
				pVec.y = pVec.y + (mrY + (mrY*(1-math.abs(dir.y)) )) + (-mrZ*-dir.y)
				pVec.z = pVec.z + (-mrZ - (-mrZ*math.abs(dir.y))) + (mrY * dir.y)
			BoneOvers[_].position.interpolation = (pAnimStep.duration * tMult)
		end
		end
		currAnim.step = currAnim.step + 1


				--pVec.y = pVec.y + (mrY + (mrZ*-dir.y))
				--pVec.z = pVec.z + (mrZ - (mrZ*math.abs(dir.y)))

	end
		

	player:set_bone_override("Arm_Right", BoneOvers["Arm_Right"])
		if not playedAnim.excludeLeftArm then
		player:set_bone_override("Arm_Left", BoneOvers["Arm_Left"])
		end
	end
end


if core.get_modpath("mcl_player") then
----------
----- (because fuckass MineClown had to screw me over with a slightly different looking, but completelly diferently rotated player model, just to look 1% closer to MineCrap.)
----------
function RWeapons_ex.HandleAnim(player,dtime)

	local pName = player:get_player_name()
	local currAnim = RWeapons_ex.PlayerAnims[pName]
	
	if currAnim and currAnim.params[currAnim.name] and os.clock() > currAnim.timer then
		local playedAnim = currAnim.params[currAnim.name]
	
	local animIdx = currAnim.step
	local ldeg = -mDeg(player:get_look_vertical())*0.875
	local dir = player:get_look_dir()

	local BoneOvers = {
		["Arm_Right"] = RWeapons_ex.BoneParms_RightArm({ldeg=ldeg,dir=dir}),
		["Arm_Left"] = RWeapons_ex.BoneParms_LeftArm({ldeg=ldeg,dir=dir}),
	}
	if RWeapons_ex.Sneaking[pName] then
		BoneOvers["Arm_Right"].position.vec.y = BoneOvers["Arm_Right"].position.vec.y+1
		BoneOvers["Arm_Left"].position.vec.y = BoneOvers["Arm_Left"].position.vec.y+1

		BoneOvers["Arm_Right"].rotation.vec.x = BoneOvers["Arm_Right"].rotation.vec.x+math.rad(22.5)
		BoneOvers["Arm_Left"].rotation.vec.x = BoneOvers["Arm_Left"].rotation.vec.x+math.rad(22.5)
	end

	local InitOV_r = RWeapons_ex.BoneParms_RightArm({ldeg=ldeg,dir=dir})
	local InitOV_l = RWeapons_ex.BoneParms_LeftArm({ldeg=ldeg,dir=dir})

	if playedAnim.steps then

	if currAnim.step > #playedAnim.steps then
		if playedAnim.endAction == "repeat" then currAnim.step = 1 end
		if playedAnim.endAction == "finish" then RWeapons_ex.SetAnim(player,{keepOverride=currAnim.keepOverride, name=currAnim.aftername or "idle"}) end
		if playedAnim.endAction == "stretch" then currAnim.step = #playedAnim.steps end
		return
	end
		local pAnimStep = playedAnim.steps[animIdx]
		local tMult = currAnim.timerMult
		currAnim.timer = os.clock() + (pAnimStep.duration * tMult)

		for _,anBone in pairs(BoneOvers) do
		if pAnimStep[_] then
			local aRot = pAnimStep[_].rot
			if pAnimStep[_].NoPointing then BoneOvers[_].rotation.vec = {x=math.rad(180),y=0,z=0} end 
			if pAnimStep[_].NotAbsolute then BoneOvers[_].rotation.absolute = false end 
			if aRot then
				local rVec = BoneOvers[_].rotation.vec
				rVec.x = (rVec.x + math.rad(math.random(aRot.x[1],aRot.x[2])))
				rVec.y = (rVec.y - math.rad(math.random(aRot.y[1],aRot.y[2])))
				rVec.z = (rVec.z + math.rad(math.random(aRot.z[1],aRot.z[2])))
			end
			BoneOvers[_].rotation.interpolation = (pAnimStep.duration * tMult)

			local aPos=pAnimStep[_].pos or {x={0,0},y={0,0},z={0,0}}
				local pVec = BoneOvers[_].position.vec
				local mrY=math.random(aPos.y[1],aPos.y[2])
				local mrZ=math.random(aPos.z[1],aPos.z[2])
				pVec.x = pVec.x + math.random(aPos.x[1],aPos.x[2])
				pVec.y = pVec.y + (mrY + (mrY*(1-math.abs(dir.y)) )) + (-mrZ*-dir.y)
				pVec.z = pVec.z + (-mrZ - (-mrZ*math.abs(dir.y))) + (mrY * dir.y)
			BoneOvers[_].position.interpolation = (pAnimStep.duration * tMult)
		end
		end
		currAnim.step = currAnim.step + 1


				--pVec.y = pVec.y + (mrY + (mrZ*-dir.y))
				--pVec.z = pVec.z + (mrZ - (mrZ*math.abs(dir.y)))

	end
		
	player:set_bone_override("Arm_Right", BoneOvers["Arm_Right"])
		if not playedAnim.excludeLeftArm then
		player:set_bone_override("Arm_Left", BoneOvers["Arm_Left"])
		end
	end
end
function RWeapons_ex.BoneParms_RightArm(params)
 return {
	position = {vec={x=0.0,y=0.25,z=1},absolute=true},
	rotation = {vec={x = math.rad(params.ldeg + 90), y = 0.15, z = 0},absolute=true,interpolation=0.1},
}
end
function RWeapons_ex.BoneParms_LeftArm(params)
return {
	position = {vec={x=0.0 - params.dir.y*0.125,y=-0.25 + params.dir.y*0.4,z=math.abs(params.dir.y)*-0.4},absolute=true},
	rotation = {vec={x = math.rad(params.ldeg*1.25 + 90),y = math.rad(-45), z = math.rad(-params.ldeg)},absolute=true,interpolation=0.1},
}
end
------
end




function RWeapons_ex.SetAnim(player,params)

	local pName = player:get_player_name()
	if RWeapons_ex.PlayerAnims[pName] then
		RWeapons_ex.PlayerAnims[pName].name = params.name or "idle"
		RWeapons_ex.PlayerAnims[pName].step = params.step or 1
		RWeapons_ex.PlayerAnims[pName].timer = params.timer or 0
		RWeapons_ex.PlayerAnims[pName].timerMult = params.timerMult or 1.0	
		RWeapons_ex.PlayerAnims[pName].aftername = params.aftername or "idle"
		RWeapons_ex.PlayerAnims[pName].keepOverride = params.keepOverride or false
	end

	local currAnim = RWeapons_ex.PlayerAnims[pName]
		if currAnim and currAnim.params[currAnim.name] and currAnim.params[currAnim.name].excludeLeftArm then
		player:set_bone_override("Arm_Left", {})
		end

	if not params.keepOverride then
	player:set_bone_override("Arm_Right", {})
	player:set_bone_override("Arm_Left", {})
	end
end


---
--- equip / movement stuff
--- 

-- ents = { {bone="",item="",params={}} }

RWeapons_ex.currSkin = {}





local fakeArmPos = 2.125
local fakeArmSize = {x=0.5125, y=0.5125, z=0.5125}

if core.get_modpath("3d_armor") or core.get_modpath("skinsdb") then 
	fakeArmPos = 2.4
	fakeArmSize = {x=0.4925, y=0.4925, z=0.4925}
end
if core.get_modpath("mcl_player") then 
	fakeArmPos = 2.4
	fakeArmSize = {x=0.4925, y=0.5475, z=0.4925}
end
if core.get_modpath("edit_skin") then 
	edit_skin.register_on_set_skin(function(player) RWeapons_ex.UpdateSkin(player) end)
end
if core.get_modpath("mcl_player") then 
	mcl_player.register_on_visual_change(function(player) RWeapons_ex.UpdateSkin(player) end)
end

function RWeapons_ex.SetWieldEnt(player,ents)
	local pName = player:get_player_name()
	if RWeapons_ex.wieldEnts[pName] == nil then RWeapons_ex.wieldEnts[pName] = {} end
	local wEnts = RWeapons_ex.wieldEnts[pName]

	for _,oldEnt in pairs(RWeapons_ex.wieldEnts[pName]) do
		if oldEnt and oldEnt:is_valid() then
			oldEnt:remove()
			RWeapons_ex.wieldEnts[pName][_]=nil
		end
	end
		local plrTexture = RWeapons_ex.currSkin[pName] or "character.png"
	if #ents~=0 then
	RWeapons_ex.wieldEnts[pName]["RightArmVis"] = core.add_entity(player:get_pos(),"rangedweapons_ex_api:wieldGun")
	RWeapons_ex.wieldEnts[pName]["RightArmVis"]:set_attach(player,"Arm_Right",{x=0,y=fakeArmPos,z=0},{x=180, y=0, z=0},true )
	RWeapons_ex.wieldEnts[pName]["RightArmVis"]:set_properties({
		textures = {plrTexture or "characte.png"},
		visual = "mesh",
		mesh = "fakearm_a.obj",
		visual_size = fakeArmSize,
	})

	RWeapons_ex.wieldEnts[pName]["LeftArmVis"] = core.add_entity(player:get_pos(),"rangedweapons_ex_api:wieldGun")
	RWeapons_ex.wieldEnts[pName]["LeftArmVis"]:set_attach(player,"Arm_Left",{x=0,y=fakeArmPos,z=0},{x=180, y=0, z=0},true )
	RWeapons_ex.wieldEnts[pName]["LeftArmVis"]:set_properties({
		textures = {plrTexture or "characte.png"},
		visual = "mesh",
		mesh = "fakearm_b.obj",
		visual_size = fakeArmSize,
	})
	end
	
	for _,newEnt in pairs(ents) do

		RWeapons_ex.wieldEnts[pName][newEnt.bone] = core.add_entity(player:get_pos(),"rangedweapons_ex_api:wieldGun")
		RWeapons_ex.wieldEnts[pName][newEnt.bone]:set_attach(player,newEnt.bone,newEnt.position or {x=0.75,y=5.4,z=1.25},newEnt.rotation or {x=-90, y=220, z=95},true )
		RWeapons_ex.wieldEnts[pName][newEnt.bone]:set_properties({wield_item = newEnt.item or "rw_ex_realguns:beretta"})
	end
end

function RWeapons_ex.UpdateWieldEnt(player,boneName,params)
	local pName = player:get_player_name()
	if RWeapons_ex.wieldEnts[pName] and RWeapons_ex.wieldEnts[pName][boneName] then
	if params.wItem then
		RWeapons_ex.wieldEnts[pName][boneName]:set_properties({wield_item = params.wItem})
	end
	if params.rot then
		RWeapons_ex.wieldEnts[pName][boneName]:set_attach(player,boneName,params.pos or {x=0.75,y=5.4,z=1.25},params.rot,true )
	end
	end
end


RWeapons_ex.HandleMobilityOverride = {
	["standard"] = function(player,mobility) player:set_physics_override({speed=mobility/100,gravity=1 + ((100-mobility)/100) }) end,
	["pova"] = function(player,mobility) 
		pova.add_override(player:get_player_name(), "rw_ex", {speed = (mobility/100)-1, gravity = (1 + ((100-mobility)/100) )-1})
		pova.do_override(player)
	end,
	["player_monoids"] = function(player,mobility) 
		player_monoids.speed:add_change(player,mobility/100,
			"rw_ex")
		player_monoids.gravity:add_change(player,1 + ((100-mobility)/100),
			"rw_ex")
	end,
	["playerphysics"] = function(player,mobility) 
		playerphysics.add_physics_factor(player, "speed", "rw_ex", mobility/100)
		playerphysics.add_physics_factor(player, "gravity", "rw_ex",1 + ((100-mobility)/100))
	end,
}

RWeapons_ex.DefaultOnSneak = function(player)
	local pName = player:get_player_name()
	local wGun = player:get_wielded_item()
	local wName = wGun:get_name()
	local regGun = core.registered_items[wName]
if regGun and regGun.ranged_capabilities and not RWeapons_ex.Sneaking[pName] then
RWeapons_ex.Sneaking[pName] = true
	--core.chat_send_player(pName,"sneak".." "..wGun:get_name())
	core.after(0.05,function() 
		local pProps = player:get_properties()
		RWeapons_ex.eyeHs[pName]= pProps.eye_height 
	end)

	if RWeapons_ex.PlayerAnims[pName] == nil or not RWeapons_ex.UnCancelledAnims[RWeapons_ex.PlayerAnims[pName].name] then
		RWeapons_ex.SetAnim(player,{name="aim"})
	else
		if RWeapons_ex.PlayerAnims[pName] then RWeapons_ex.PlayerAnims[pName].aftername="aim" end
	end

	player:set_fov(1/(RWeapons_ex.GetRangedCaps(player).zoom or 1.5),true,0.2)
	RWeapons_ex.AddRecoil(player,0)
	if regGun and regGun.AimOverlay then
		if RWeapons_ex.gunAimOvers[pName] then 
			player:hud_remove(RWeapons_ex.gunAimOvers[pName]) 
			RWeapons_ex.gunAimOvers[pName] = nil
		end


			local tOverlay = regGun.AimOverlay
			if tOverlay.IMG then
			RWeapons_ex.gunAimOvers[pName] = player:hud_add({
				type = "image",
				name = "gun_aim_overlay",
				text = tOverlay.IMG,
				scale = {x = tOverlay.scale or 3,y = tOverlay.scale or 3},
				position = {x = 0.5, y = 0.5},
				offset = {x = 0, y = 0},
				alignment = {x = 0, y = 0}
			})
			end
			if tOverlay.hideCrosshair then
				if RWeapons_ex.gunCrosshairs[pName] then
				player:hud_change(RWeapons_ex.gunCrosshairs[pName], "text", "rangedweapons_invis.png")
				end
			end
			if tOverlay.hideArms then
				if RWeapons_ex.wieldEnts[pName] then 
					local obsv = {}
					for _,player in ipairs(core.get_connected_players()) do
						if player:get_player_name() ~= pName then
						table.insert(player:get_player_name())
						end
					end
					for _,wEnt in pairs(RWeapons_ex.wieldEnts[pName]) do
						if wEnt and wEnt:is_valid() then
						wEnt:set_observers(obsv)
						end
					end
				end
			end
	end
end end

RWeapons_ex.UnCancelledAnims = {["equip"]=true,["reload_start"]=true}


RWeapons_ex.DefaultOnUnSneak = function(player)
	local pName = player:get_player_name()
	local wGun = player:get_wielded_item()
	local regGun = core.registered_items[wGun:get_name()]
if RWeapons_ex.Sneaking[pName] then
RWeapons_ex.Sneaking[pName] = false
	--core.chat_send_player(pName,"unsneak")
	core.after(0.05,function() 
		local pProps = player:get_properties()
		RWeapons_ex.eyeHs[pName]= pProps.eye_height 
	end)
	if RWeapons_ex.PlayerAnims[pName] == nil or not RWeapons_ex.UnCancelledAnims[RWeapons_ex.PlayerAnims[pName].name] then
		RWeapons_ex.SetAnim(player,{name="idle"})
	else
		if RWeapons_ex.PlayerAnims[pName] then RWeapons_ex.PlayerAnims[pName].aftername="idle" end
	end

	player:set_fov(1,true,0.2)
	RWeapons_ex.AddRecoil(player,0)
	if RWeapons_ex.gunAimOvers[pName] then player:hud_remove(RWeapons_ex.gunAimOvers[pName]) end
	if regGun and regGun.AimOverlay then
		if regGun.AimOverlay.hideCrosshair then
			if RWeapons_ex.gunCrosshairs[pName] then
			player:hud_change(RWeapons_ex.gunCrosshairs[pName], "text", "rangedweapons_crosshair.png")
			end
		end
		if regGun.AimOverlay.hideArms then
			if RWeapons_ex.wieldEnts[pName] then 
				for _,wEnt in pairs(RWeapons_ex.wieldEnts[pName]) do
					if wEnt and wEnt:is_valid() then
					wEnt:set_observers(nil)
					end
				end
			end
		end
	end


end end

RWeapons_ex.CheckOnUnequipWeapon = function(player,weaponName)

	local pName = player:get_player_name()
	RWeapons_ex.stepPlayers[pName] = nil
	RWeapons_ex.currMouseButton[pName] = "LMB"
	local regGun = core.registered_items[weaponName]

	if RWeapons_ex.UsedPhysicsMod == "" then
			RWeapons_ex.HandleMobilityOverride["standard"](player,100)
	else
			RWeapons_ex.HandleMobilityOverride[RWeapons_ex.UsedPhysicsMod](player,100)
	end

	if RWeapons_ex.wpnCharges[pName] and RWeapons_ex.wpnCharges[pName]>0 then
		RWeapons_ex.wpnCharges[pName] = 0
		player:set_fov(1,true,0.1)
	end

	-----
	if rSettings_ArmAnim then
	RWeapons_ex.SetWieldEnt(player,{})
			local objects = core.get_objects_inside_radius(player:get_pos(), 1.5)
			for _, object in pairs(objects) do
				local entity = object:get_luaentity()
				if entity and entity.wielder == pName then
				object:set_observers(nil)
				end
			end 
	RWeapons_ex.RemovePlayerStep(player,"GunAnim")
	player:set_bone_override("Arm_Right", {})
	player:set_bone_override("Arm_Left", {})
	end
	-----
	player:get_meta():set_int("show_wielded_item",0)

	for i=1,#RWeapons_ex.OnUnequipped do RWeapons_ex.OnUnequipped[i](player,weaponName) end
	if regGun.FullAuto and regGun.FullAuto==true then
	RWeapons_ex.RemovePlayerStep(player,"AutoGunStep")
	end
	RWeapons_ex.RemoveGunIcon(player)
	RWeapons_ex.DefaultOnUnSneak(player)
end


function RWeapons_ex.CheckOnEquipWeapon(player,weaponItem)

local ItemName = weaponItem:get_name()
local meta = weaponItem:get_meta()
local pName = player:get_player_name()
local regGun = core.registered_items[ItemName]
local rCaps = RWeapons_ex.GetRangedCaps(player)

	for i=1,#RWeapons_ex.OnEquipped do RWeapons_ex.OnEquipped[i](player,weaponItem) end

	local mobilityAmt = 100
	if rCaps.mobility then mobilityAmt = rCaps.mobility end

	if RWeapons_ex.UsedPhysicsMod == "" then
			RWeapons_ex.HandleMobilityOverride["standard"](player,mobilityAmt)
	else
			RWeapons_ex.HandleMobilityOverride[RWeapons_ex.UsedPhysicsMod](player,mobilityAmt)
	end

-------------------
if rSettings_ArmAnim and regGun.RW_anim then
	RWeapons_ex.PlayerAnims[pName] = {params=regGun.RW_anim,name="idle",step = 1,timer=0,timerMult = 1.0}
	RWeapons_ex.AddPlayerStep(player,"GunAnim",RWeapons_ex.HandleAnim)

		local invIMG = meta:get_string("inventory_image")
		meta:set_string("wield_image","")
		RWeapons_ex.SetWieldEnt(player,{{bone="Arm_Right",item=weaponItem,position = regGun.wieldPos,rotation = regGun.wieldRot }})
		meta:set_string("wield_image","rangedweapons_invis.png")

			local objects = core.get_objects_inside_radius(player:get_pos(), 1.5)
			for _, object in pairs(objects) do
				local entity = object:get_luaentity()
				if entity and entity.wielder == pName then
				object:set_observers({})
				end
			end 
		player:get_meta():set_int("show_wielded_item",2)
else
	if meta:get_string("wield_image") == "rangedweapons_invis.png" then meta:set_string("wield_image","") end
end
-------------------

if regGun.RW_EX_gunIcon and rSettings_gunHud==true then
	RWeapons_ex.AddOrSetGunIcon(player)
end
if regGun.RW_EX_crosshair then
	RWeapons_ex.AddOrSetGunCrosshair(player)
end

	if regGun.Do_RW_EX_step then
	RWeapons_ex.stepPlayers[pName] = regGun.Do_RW_EX_step
	else
	RWeapons_ex.stepPlayers[pName] = nil
	end
	local meta = weaponItem:get_meta()
	RWeapons_ex.wpnCharges[pName] = 0
	local rldStage = meta:get_int("ReloadStage")
	local cdStage = meta:get_int("CooldownStage")
	if regGun.ReloadStages and rldStage>0 and regGun.ReloadStages[rldStage] then
		RWeapons_ex.ReloadDelays[pName] = os.clock() + regGun.ReloadStages[rldStage].delay
	end
	if regGun.CooldownStages and cdStage>0 and regGun.CooldownStages[cdStage] then
		RWeapons_ex.Cooldowns[pName] = os.clock() + (regGun.CooldownStages[cdStage].delay * (rCaps.cooldown or 1.0))
	end
if regGun.ResetImage then
	if meta:get_string("inventory_image")~="" then
		meta:set_string("inventory_image","")
	end
end
if regGun.ChargeStages then
	if meta:get_int("is_loaded")==0 then
		weaponItem = RWeapons_ex.UpdateWieldWeaponImage(player,weaponItem,{typeFunc = "default",DoReturn = true})
		player:set_wielded_item(weaponItem)
	else
		local gunStats = RWeapons_ex.GetRangedCaps(player)
		RWeapons_ex.wpnCharges[pName] = gunStats.chargeTime or 1
		player:set_fov(1/1.25,true,0.05)
	end
	RWeapons_ex.Recoils[pName] = 0
	RWeapons_ex.AddRecoil(player,0)
end
player:set_wielded_item(weaponItem)

	local isSneak = RWeapons_ex.Sneaking[pName]
	RWeapons_ex.SetAnim(player,{name="equip",keepOverride=true})

		if regGun.bowType and regGun.bowType == "crossbow" and meta:get_int("is_loaded")~=0 then
		RWeapons_ex.SetAnim(player,{name="aim",timerMult = 1.0})
		end
end



---
--- projectile launching
---

RWeapons_ex.ShootChecks = {}

RWeapons_ex.CanShoot = function(player)
	for _,sc in pairs(RWeapons_ex.ShootChecks) do
		if sc(player)==false then
		return false
		end
	end
	return true
end

RWeapons_ex.FireProjectile = function(itemstack, player, misc)
	local pName = player:get_player_name()
	local gunCaps = RWeapons_ex.GetRangedCaps(player)

	local weapon_acc = gunCaps.accuracy or 100
	local weapon_inaccuracy = RWeapons_ex.CalcInaccuracy(player)
weapon_inaccuracy = weapon_inaccuracy + (RWeapons_ex.Recoils[player:get_player_name()]*(weapon_acc/200))

		local pos = player:get_pos()
		local ppos = player:get_pos()
		local dir = player:get_look_dir()
		local yaw = player:get_look_horizontal()
	if pos and ppos then
			--local eyeH = player:get_properties().eye_height
			local eyeH = RWeapons_ex.eyeHs[pName] or 1.0

			ppos.y = ppos.y + eyeH
			pos.y = pos.y + eyeH
			pos.x = pos.x+(1.0*dir.x)
			pos.z = pos.z+(1.0*dir.z)
			pos.y = pos.y+(1.0*dir.y)

dir.x = dir.x + math.random(-weapon_inaccuracy,weapon_inaccuracy)/1000
dir.y = dir.y + math.random(-weapon_inaccuracy,weapon_inaccuracy)/1000
dir.z = dir.z + math.random(-weapon_inaccuracy,weapon_inaccuracy)/1000

local shot_proj = core.add_entity(pos,"rangedweapons_ex_api:projectile")

	local projVel = {x=dir.x*(misc.vel or 50), y=dir.y*(misc.vel or 50), z=dir.z*(misc.vel or 50)}
shot_proj:set_rotation({x=0,y=yaw - math.pi/2,z=0})
shot_proj:set_velocity(projVel)
shot_proj:set_rotation({x=0,y=yaw - math.pi/2,z=0})
	local luaProj = shot_proj:get_luaentity()
	luaProj.lastpos = ppos
	luaProj.InitVelocity = projVel
	luaProj.owner = player
	luaProj.force = 100
	luaProj.fall = 0
	luaProj.timeFired = os.clock()
	
	if shot_proj then return shot_proj end
end 	
end 

RWeapons_ex.EjectCasing = function(player,casingItem,misc)
		local pos = player:get_pos()
		local dir = player:get_look_dir()
		local yaw = player:get_look_horizontal()
		if pos then
			pos.y = pos.y + (1.65 + (misc.ejectY_add or -0.25) )
			pos.x = pos.x+((misc.ejectDist or 1.0)*dir.x+(dir.z*0.325))
			pos.z = pos.z+((misc.ejectDist or 1.0)*dir.z+(dir.x*-0.325))
			pos.y = pos.y+((misc.ejectDist or 1.0)*dir.y)
dir.x = dir.x + math.random(-200,200)/1000
dir.y = dir.y + math.random(-200,200)/1000
dir.z = dir.z + math.random(-200,200)/1000
local projVel = {x=dir.x*(4 * (misc.ejectDir or -1)), y=(dir.y*(4 * (misc.ejectDir or -1))) + 5, z=dir.z*(4 * (misc.ejectDir or -1))}

if rSettings_PartiCasings then

	local shRitem = misc.CasingEntInitProps and misc.CasingEntInitProps.wield_item and ItemStack(misc.CasingEntInitProps.wield_item):get_meta():get_string("inventory_image") or core.registered_items[casingItem] and core.registered_items[casingItem].inventory_image

	local shTXT = shRitem or "rangedweapons_casing.png"
	core.add_particle({
		velocity = projVel,
		acceleration = {x=0,y=-20,z=0},
		pos = pos,
		expirationtime = 4,
		collisiondetection = true,
		size = 3,
		drag = {x=1, y=1, z=1},
		bounce = {min = 0.5, max = 1},
		texture = {name=shTXT,blend = "clip"},
	})
	if rSettings_a_rec >= 3 and misc.LeaveBehind then
		local inv = player:get_inventory()
		inv:add_item("main",casingItem)
	end

else

local shot_proj = core.add_entity(pos,"rangedweapons_ex_api:casing")
shot_proj:set_properties({textures = {casingItem} })
if misc.rotate then
shot_proj:get_luaentity().RotDir = {x=(math.random(-100,100)*misc.rotate)/20,y=(math.random(-100,100)*misc.rotate)/20,z=(math.random(-500,500)*misc.rotate)/20}
end
	if misc.CasingEntInitProps then
	shot_proj:set_properties(misc.CasingEntInitProps)
	end

	local luaEnt = shot_proj:get_luaentity()
	if misc.canBounce then luaEnt.canBounce = true end
	luaEnt.lastpos = pos
	if rSettings_a_rec >= 3 and misc.LeaveBehind then
		luaEnt.MaxLifeTime = RWeapons_ex.settings.CasingLifeTime[2]
		luaEnt.leftShell = casingItem
	end
	shot_proj:set_rotation({x=0,y=yaw,z=0})
	shot_proj:set_velocity(projVel)
	shot_proj:set_acceleration({x=0, y= -20, z=0})
end

end
end

RWeapons_ex.AfterShoot = function(itemstack, player, pointed_thing, usedAmmo, ammoSaved)
	local pName = player:get_player_name()
	local gunCaps = RWeapons_ex.GetRangedCaps(player)
	local gunDef = core.registered_items[itemstack:get_name()]
	local meta = itemstack:get_meta()
	local added_recoil = gunCaps.recoil
	if usedAmmo and usedAmmo.AmmoCaps and usedAmmo.AmmoCaps.recoil then added_recoil = added_recoil*usedAmmo.AmmoCaps.recoil end
		if RWeapons_ex.Sneaking[pName] then
		RWeapons_ex.AddRecoil(player,added_recoil*0.75)
		else
		RWeapons_ex.AddRecoil(player,added_recoil)
		end
	if gunCaps.shootSound then 
		core.sound_play(gunCaps.shootSound.name, {
			object = player, 
			gain = gunCaps.shootSound.gain or 1.0, 
			pitch = 0.9 + (math.random(0,20)/100),
			max_hear_distance = gunCaps.shootSound.dist or 128,
		}, true) 
	end
	if gunCaps.cooldown then RWeapons_ex.Cooldowns[pName] = os.clock() + gunCaps.cooldown end
	if gunDef and gunDef.CooldownStages then RWeapons_ex.Cooldowns[pName] = os.clock() + (gunDef.CooldownStages[1].delay * (gunCaps.cooldown or 1.0)) 
		meta:set_int("CooldownStage",1)
			if ammoSaved==false and not gunDef.storeCasing then
			meta:set_int("CasingAMT",meta:get_int("CasingAMT")+1)
			end
		--player:set_wielded_item(itemstack)
	end


	if RWeapons_ex.RecoilPitch[pName]==nil then RWeapons_ex.RecoilPitch[pName] = {goal=0,curr=0} end
	RWeapons_ex.RecoilPitch[pName].goal = 0.4 * 2.5
	RWeapons_ex.RecoilPitch[pName].curr = -1 * 2.5
		if gunDef.FullAuto then
			RWeapons_ex.RecoilPitch[pName].goal = RWeapons_ex.RecoilPitch[pName].goal * 0.3
			RWeapons_ex.RecoilPitch[pName].curr = RWeapons_ex.RecoilPitch[pName].curr * 0.3
		end

		if ammoSaved==false then
		if gunDef.eject_casing and meta:get_string("AmmoName") then
			local ammoDef = core.registered_items[meta:get_string("AmmoName")]
				if ammoDef and ammoDef.casing then
				RWeapons_ex.EjectCasing(player,ammoDef.casing,{LeaveBehind = true,rotate = 1,canBounce = true})
				end
		end
		if gunDef.storeCasing and meta:get_string("AmmoName")~="" then
			local ammoDef = core.registered_items[meta:get_string("AmmoName")]
				if ammoDef and ammoDef.casing then
					meta:set_string("sCasing", ammoDef.casing)
					meta:set_int("CasingAMT", meta:get_int("CasingAMT")+1)
				end
		end
		end
		local gunDur = gunCaps.durability 
		local useDur = rSettings_gunDur
		local unbreak = 100+(gunCaps.unbreaking or 0)

		if useDur and gunDur and gunDur>0 and math.random(0,unbreak)<=100 then
			if (math.ceil(65535/gunDur) + itemstack:get_wear() > 65535) then
				local pos = player:get_pos()
				pos.y = pos.y + 1.0
				local dir = player:get_look_dir()
				local GetGunAmmo = RWeapons_ex.GetGunAmmo(itemstack)
				if RWeapons_ex.GetSpecialAmmo[GetGunAmmo.name] then
					local aName = (meta:get_string("AmmoTrueName") ~= "" and meta:get_string("AmmoTrueName")) or meta:get_string("AmmoName")
					local ULD = RWeapons_ex.GetSpecialAmmo[GetGunAmmo.name].unload(player,aName,GetGunAmmo.count)
					if ULD then  
						local AmmoDrop = core.add_item(pos, ULD)
						if AmmoDrop then AmmoDrop:set_velocity({x=dir.x * 10,y=dir.y * 10,z=dir.z * 10}) end
					end
				else
					local ammoST = GetGunAmmo.name.." "..GetGunAmmo.count
						local AmmoDrop = core.add_item(pos, ammoST)
						if AmmoDrop then AmmoDrop:set_velocity({x=dir.x * 10,y=dir.y * 10,z=dir.z * 10}) end
				end
				local bPos = {x=pos.x + dir.x,y=pos.y + dir.y,z=pos.z + dir.z}
				RWeapons_ex.SpawnProjBreakParticles(bPos,itemstack:get_name())
			end
			itemstack:add_wear(math.ceil(65535/gunDur))
		end

		return itemstack
end

function RWeapons_ex.ExplSharapVisual(self,dtime)
	if self.object:get_pos() then
	local sPos = self.object:get_pos()
	core.add_particle({
		pos = sPos,
		expirationtime = 1.5,
          	acceleration = {x=math.random(-10.0,10.0)/10, y=math.random(25.0,50.0)/10, z=math.random(-10.0,10.0)/10},
		size = (1 * (self.force/3))+4,
		collisiondetection = true,
		texture = "rangedweapons_boom_smokeball.png",
     		animation = {type="vertical_frames", aspect_w=8, aspect_h=8, length = 1.55,},
		glow = 14,
	})
	end
	local oVel = self.object:get_velocity()
	self.object:add_velocity({x=oVel.x*-0.005,y=0,z=oVel.z*-0.005})
	self.force = self.force*0.98
	self.life_timer = 0
	if self.force<10 then self.object:remove() end
end


RWeapons_ex.MakeForcePush = function(pos,params)
	local rang = params.range or 5
	local kb = params.knockback or 25
	core.add_particle({
		pos = pos,
		expirationtime = 0.2,
		size = rang*24,
		texture = "rangedweapons_force_blast.png",
		glow = 69,
          	animation = {type="vertical_frames", aspect_w=64, aspect_h=64, length = 0.20},
	})

	for pushed in core.objects_inside_radius(pos, rang) do 
		if pushed and pushed:get_pos() and ((pushed:get_luaentity() and not RWeapons_ex.ExcludedEntities[pushed:get_luaentity().name]) or (pushed:is_player())) then
		local pushedPos = pushed:get_pos()
		local vDis = vector.distance(pushedPos,pos)
			local distMult = 1
			--if rang > 0 then distMult = 0.5 + ((1 - (vDis/rang))*0.5) end
				local fKB = kb * distMult
			local pVel = pushed:get_velocity()
			local yVel = 0
			if pVel.y < 0 then
				yVel = pVel.y*-0.5
			end
			local pushDir = vector.direction({x=pos.x,y=pos.y-0.6,z=pos.z},{x=pushedPos.x,y=(pushedPos.y+1.1),z=pushedPos.z})
			local pushKB = {x=pushDir.x*fKB,y=(pushDir.y*fKB)+yVel,z=pushDir.z*fKB}
			pushed:add_velocity(pushKB)
		end
	end
end


RWeapons_ex.ExplosionVisual_default = function(pos,pwr)
	for i=1,math.random(math.ceil(pwr),math.ceil(pwr*2)) do
	local rndPos = {x=pos.x+(math.random(-pwr*10,pwr*10)/10),y=pos.y+(math.random(-pwr*2,pwr*10)/10),z=pos.z+(math.random(-pwr*10,pwr*10)/10)}
	local sharapnel = core.add_entity(rndPos,"rangedweapons_ex_api:proj_residue")
		local sharEnt = sharapnel:get_luaentity()
		sharapnel:set_properties({physical=true})
		sharEnt.force = pwr*25
		sharEnt.StepFunc = RWeapons_ex.ExplSharapVisual
		sharapnel:add_velocity({x=math.random(-pwr*50,pwr*50)/10,y=math.random(pwr*40,pwr*80)/10,z=math.random(-pwr*50,pwr*50)/10})
		sharapnel:set_acceleration({x=0,y=-pwr*5,z=0})
	end
	for i=1,pwr*12 do
	local rndDesp = 1+(math.random(1,20)/40)
	local rndPos = {x=pos.x+(math.random(-pwr*10,pwr*10)/10),y=pos.y+(math.random(-pwr*10,pwr*10)/10),z=pos.z+(math.random(-pwr*10,pwr*10)/10)}
	core.add_particle({
		pos = rndPos,
		expirationtime = 2.0*rndDesp,
          	acceleration = {x=(math.random(-50,50)/10)*(1+(i/10)), y=(math.random(0,50)/10) + i, z=(math.random(-50,50)/10)*(1+(i/10)) },
		size = math.random(pwr*16,pwr*24) + i,
		texture = {name="rangedweapons_boom_smokeball.png",blend = "alpha"},
     		animation = {type="vertical_frames", aspect_w=8, aspect_h=8, length = 2.05*rndDesp,},
		glow = 10,
	})
	end
		core.sound_play("rw_explosion", {
			pos = pos,
			gain = 2.0+(pwr*0.5), 
			pitch = 0.90 + (math.random(0,10)/100),
			max_hear_distance = 96+(pwr*24),
		}, true) 
end


RWeapons_ex.ExplosionVisual_underwater = function(pos,pwr)
	local initNode = core.get_node(pos)

	core.add_particle({
		pos = {x=pos.x,y=pos.y+0.5,z=pos.z},
		expirationtime = 0.5,
		size = math.random(pwr*16,pwr*24),
		texture = {name="rw_puff.png",blend = "clip"},
     		animation = {type="vertical_frames", aspect_w=8, aspect_h=8, length = 0.55},
		glow = 4,
	})
		core.sound_play("rw_pistol_a", {
			pos = pos,
			gain = 1.0+(pwr*0.25), 
			pitch = 0.90 + (math.random(0,10)/100),
			max_hear_distance = 32+(pwr*16),
		}, true) 
	local spPos = {x=pos.x,y=math.floor(pos.y),z=pos.z}
	for i=1,math.ceil(pwr*3) do
		spPos.y = spPos.y + 1
		local tNode = core.get_node(spPos)
		local regnode = core.registered_nodes[tNode.name] 
		if regnode and regnode.walkable==false and regnode.name ~= initNode.name then
				------------
				spPos.y = spPos.y + 1.0
			local BlockName = initNode.name
			local partTexture = (core.registered_nodes[BlockName] and core.registered_nodes[BlockName].tiles and core.registered_nodes[BlockName].tiles[1]) or nil
			if partTexture then
				if partTexture.name then partTexture = partTexture.name end
				for i=1,math.random(32,48) do
					local pSize = math.random(4,8)
					core.add_particle({
						pos = {x=math.random(spPos.x-2,spPos.x+2),y=math.random(spPos.y-3,spPos.y+1),z=math.random(spPos.z-2,spPos.z+2)},
						velocity = {x=math.random(-9.0,9.0), y=math.random(9.0,16.0), z=math.random(-9.0,9.0)},
          					acceleration = {x=0, y=math.random(-12.0,-18.0), z=0},
						drag = {x=1.5, y=0, z=1.5},
						expirationtime = 3.0,
						collision_removal = true,
						size = pSize/2,
						collisiondetection = true,
						vertical = false,
						texture = ""..partTexture.."^[resize:"..pSize.."x"..pSize.."".."",
					glow = 0,
					})
					end
				end


				spPos.y = spPos.y + 2.5
				core.add_particle({
					pos = spPos,
					expirationtime = 0.6,
					size = 96,
					collisiondetection = true,
					vertical = false,
					texture = "rw_water_splash.png",
     					animation = {type="vertical_frames", aspect_w=8, aspect_h=8, length = 0.625,},
					vertical = true,
					glow = 0,
				})
				-------------------
			break
		end
	end
end



RWeapons_ex.MakeExplosion = function(pos,params)
	local pwr = params.power or 4
	local tNode = core.get_node(pos)
	local rang = params.range or pwr
	local nodeDef = core.registered_nodes[tNode.name]
	local dmgMult = 1.0

	if nodeDef and nodeDef.groups and nodeDef.groups["water"] then
		pwr = pwr/2
		rang = rang/2
		dmgMult = dmgMult/2
		RWeapons_ex.ExplosionVisual_underwater(pos,pwr)
	else
		RWeapons_ex.ExplosionVisual_default(pos,pwr)
	end



	for boomed in core.objects_inside_radius(pos, rang) do 
		if boomed and boomed:get_pos() and ((boomed:get_luaentity() and not RWeapons_ex.ExcludedEntities[boomed:get_luaentity().name]) or (boomed:is_player())) then
		local boomedPos = boomed:get_pos()
		local vDis = vector.distance(boomedPos,pos)
			local distMult = 1
			if pwr > 0 then distMult = 1 - (vDis/rang) end
		local dmg = params.damage or {fleshy = 10,knockback = 30}
		local final_damage = {}
			for _,d in pairs(dmg) do
				final_damage[_] = (d * distMult) * dmgMult
			end
			local fKB = (final_damage.knockback or 1)
			local boomDir = vector.direction({x=pos.x,y=pos.y,z=pos.z},{x=boomedPos.x,y=(boomedPos.y+0.5),z=boomedPos.z})
			local boomKB = {x=boomDir.x*fKB,y=boomDir.y*fKB,z=boomDir.z*fKB}

			final_damage.explosion = 1
			boomed:punch(params.causer or boomed, 1.0, {full_punch_interval = 1.0,damage_groups = final_damage }, nil)
			boomed:add_velocity(boomKB)
		end
	end
end


---
--- image / description generation
---

RWeapons_ex.MakeProjectileItem = function(textureName,misc)
	local ITM = ItemStack("rangedweapons_ex_api:pullet_proj_item")
	local itmMeta = ITM:get_meta()
	itmMeta:set_string("inventory_image",textureName)
	ITM = ITM:to_string()
	return ITM
end

function RWeapons_ex.CreateDescription(definition)
local tCaps = definition.ranged_capabilities
local DescMade = ""
local DescColor = "#ffff00"
DescMade = DescMade..(definition.short_description or "...")
if tCaps then
	if tCaps.damage and tCaps.damage.fleshy then
	DescMade = DescMade.."\n"..core.colorize(DescColor,"Ranged Damage: "..tCaps.damage.fleshy) 
	end
	if tCaps.crit then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Crit Chance: "..tCaps.crit.."%") 
	end
	if tCaps.critMult then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Crit Damage Bonus: "..(tCaps.critMult*100).."%") 
	end
	if definition.CooldownStages then
		local cDown = 0
		for _,cd in ipairs(definition.CooldownStages) do
		cDown = cDown + cd.delay
		end
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Cooldown: "..(cDown * tCaps.cooldown or 1).." sec") 
	else
		if tCaps.cooldown then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Cooldown: "..tCaps.cooldown.." sec") 
		end
	end
	if definition.ReloadStages then
		local cDown = 0
		for _,cd in ipairs(definition.ReloadStages) do
		cDown = cDown + cd.delay
		end
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Reload Delay: "..(cDown).." sec") 
	end
	if tCaps.chargeTime then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Draw Delay: "..tCaps.chargeTime.." sec") 
	end
	if tCaps.velocity then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Velocity: "..tCaps.velocity) 
	end
	if tCaps.accuracy then
	DescMade = DescMade.."\n"..core.colorize(DescColor,"Accuracy: "..tCaps.accuracy) 
	end
	if tCaps.recoil then
	DescMade = DescMade.."\n"..core.colorize(DescColor,"Recoil: "..tCaps.recoil) 
	end
	if tCaps.AmmoSave then 
		DescMade = DescMade.."\n"..core.colorize(DescColor,tCaps.AmmoSave.."% chance not to consume ammo") 
	end
	if tCaps.mobility then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Mobility: "..tCaps.mobility) 
	end
	if (not core.get_modpath("mcl_core")) and tCaps.armor_pen and tCaps.armor_pen.fleshy then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Armor Penetration: "..tCaps.armor_pen.fleshy.."%") 
	end
		if definition.ammo then
			local ammoSTR = "\n"..core.colorize(DescColor,"Ammo:")
			for aName,aDets in pairs(definition.ammo) do
				local ammoName = ""
				if RWeapons_ex.AmmoGroupNames[string.gsub(aName,"group:","")] then 
					ammoName = "     "..RWeapons_ex.AmmoGroupNames[string.gsub(aName,"group:","")]
				else
					if core.registered_items[aName] then
					local tItem = core.registered_items[aName]
					ammoName = "     "..(tItem.short_description or tItem.description or "IDK")
					end
				end
				ammoSTR = ammoSTR.."\n"..core.colorize("#FFAA00",ammoName)
				if aDets.max and aDets.max~=0 then ammoSTR=(ammoSTR.." ("..aDets.max..")") end
				if aDets.use and aDets.use>1 then ammoSTR=(ammoSTR.." x"..aDets.use) end
				ammoSTR = ammoSTR
			end
			DescMade = (DescMade..ammoSTR)
		end
	if definition.extra_desc then DescMade = (DescMade.."\n"..definition.extra_desc) end
end
return DescMade
end

function RWeapons_ex.CreateAmmoDescription(definition)
local tCaps = definition.AmmoCaps
local DescMade = ""
local DescColor = "#ffff00"
if tCaps then
	if tCaps.damage and tCaps.damage.fleshy then
	DescMade = DescMade.."\n"..core.colorize(DescColor,"Ranged Damage: "..tCaps.damage.fleshy) 
	end
	if tCaps.crit then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Crit Chance: "..tCaps.crit.."%") 
	end
	if tCaps.critMult then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Crit Damage Bonus: "..(tCaps.critMult*100).."%") 
	end
	if tCaps.cooldown then
	DescMade = DescMade.."\n"..core.colorize(DescColor,"Cooldown: "..tCaps.cooldown.." sec") 
	end
	if tCaps.velocity then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Velocity: "..tCaps.velocity) 
	end
	if tCaps.recoil then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Recoil: "..tCaps.recoil.."x") 
	end
	if (not core.get_modpath("mcl_core")) and tCaps.armor_pen and tCaps.armor_pen.fleshy then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Armor Penetration: "..tCaps.armor_pen.fleshy.."%") 
	end
	if tCaps.acc_mult then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Accuracy Multiplier: "..tCaps.acc_mult.."x") 
	end
	if tCaps.AmmoSave then 
		DescMade = DescMade.."\n"..core.colorize(DescColor,tCaps.AmmoSave.."% chance not to consume ammo") 
	end
	if definition.extra_desc then DescMade = (DescMade.."\n"..definition.extra_desc) end
end
return DescMade
end

function RWeapons_ex.CreateThrowableDescription(definition)
local tCaps = definition.ranged_capabilities
local DescMade = ""
local DescColor = "#ffff00"
if tCaps then
	if tCaps.damage and tCaps.damage.fleshy then
	DescMade = DescMade.."\n"..core.colorize(DescColor,"Ranged Damage: "..tCaps.damage.fleshy) 
	end
	if tCaps.crit then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Crit Chance: "..tCaps.crit.."%") 
	end
	if tCaps.critMult then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Crit Damage Bonus: "..(tCaps.critMult*100).."%") 
	end
	if tCaps.velocity then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Velocity: "..tCaps.velocity) 
	end
	if tCaps.accuracy then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Accuracy: "..tCaps.accuracy) 
	end
	if (not core.get_modpath("mcl_core")) and tCaps.armor_pen and tCaps.armor_pen.fleshy then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Armor Penetration: "..tCaps.armor_pen.fleshy.."%") 
	end
	if tCaps.recoil then
		DescMade = DescMade.."\n"..core.colorize(DescColor,"Recoil: "..tCaps.recoil) 
	end
	if tCaps.AmmoSave then 
		DescMade = DescMade.."\n"..core.colorize(DescColor,tCaps.AmmoSave.."% chance not to consume ammo") 
	end
	if definition.extra_desc then DescMade = (DescMade.."\n"..definition.extra_desc) end
end
return DescMade
end

function RWeapons_ex.CreateAmmoContainerDesc(itemstack)
	local regItem = core.registered_items[itemstack:get_name()]
	local meta = itemstack:get_meta()
	local cap = meta:get_int("ammo_cap")
	local maxCap = regItem.AmmoCaps and regItem.AmmoCaps.capacity or 1

	meta:set_wear_bar_params({color_stops = {"#00ffff"} })
	itemstack:set_wear(1 + (65534 * (1-(cap/maxCap))) )
	meta:set_string("description", regItem.description.."\n"..core.colorize("#00ffff","Capacity: "..cap.."/"..maxCap))
	return itemstack
end

RWeapons_ex.IMGupdateFuncs = {
["default"] = function(player,itemstack,misc)
	local regItem = core.registered_items[itemstack:get_name()]
	local meta = itemstack:get_meta()
	local GenImage = misc.MainIMG or regItem.init_image or regItem.inventory_image or ""
	local overs = {}
	if regItem.defaultOverlays then
		for _,over in pairs(regItem.defaultOverlays) do
			overs[_] = over
		end
	end
	local rldStage = meta:get_int("ReloadStage")
	if (rldStage > 0 and regItem.rld_mag_stage == nil)  or ((regItem.rld_mag_stage and regItem.rld_mag_stage > rldStage) and rldStage~=0) then overs["mag"] = nil end
	for _,fover in pairs(overs) do
		GenImage = (GenImage.."^"..fover.img)
	end

	if meta:get_int("is_enchanted") == 1 then
		GenImage = GenImage.."^(("..GenImage.."^[contrast:127:127)^[mask:rw_enc_glint.png^[opacity:80)"
	end
	if misc.BehindIMG then
		GenImage = (misc.BehindIMG.."^"..GenImage)
	end
		if meta:get_string("inventory_image") ~= GenImage then
		meta:set_string("inventory_image",GenImage)
		end

	if regItem.RW_anim and rSettings_ArmAnim then
		meta:set_string("wield_image","")
		RWeapons_ex.UpdateWieldEnt(player,"Arm_Right",{wItem=itemstack})
		meta:set_string("wield_image","rangedweapons_invis.png")
	end

	return itemstack
end,
["charge_bow"] = function(player,itemstack,misc)
	local regItem = core.registered_items[itemstack:get_name()]
	local meta = itemstack:get_meta()
	local GenImage = misc.MainIMG or regItem.inventory_image or ""
	local regAmmo = core.registered_items[meta:get_string("AmmoName")]
	if regItem.ChargeStages and misc.drawProg then
		local chState = math.floor(misc.drawProg * #regItem.ChargeStages)
		if chState>0 then
			GenImage = regItem.ChargeStages[chState]
		end
	end
	if meta:get_int("is_enchanted") == 1 then
		GenImage = GenImage.."^(("..GenImage.."^[contrast:127:127)^[mask:rw_enc_glint.png^[opacity:80)"
	end
	if (not regItem.NoArrowOverlay) and regAmmo and regAmmo.ChargeStages and misc.drawProg then
		local amState = math.floor(misc.drawProg * #regAmmo.ChargeStages)
		if amState>0 then
			GenImage = GenImage.."^"..regAmmo.ChargeStages[amState]
		end
	end
		if meta:get_string("inventory_image") ~= GenImage then
		meta:set_string("inventory_image",GenImage)
		end
	if regItem.RW_anim and rSettings_ArmAnim then
		meta:set_string("wield_image","")
		RWeapons_ex.UpdateWieldEnt(player,"Arm_Right",{wItem=itemstack})
		meta:set_string("wield_image","rangedweapons_invis.png")
	end

	if not misc.NoReturn then
	return itemstack
	end
end,
}

function RWeapons_ex.UpdateWieldWeaponImage(player,itemstack,misc)
	local regItem = core.registered_items[itemstack:get_name()]
	if misc.typeFunc then
		itemstack = RWeapons_ex.IMGupdateFuncs[misc.typeFunc](player,itemstack,misc)
	end
		if misc.DoReturn then
			return itemstack
		else
			player:set_wielded_item(itemstack)
		end
end

--
-- reloads and cooldowns
--

RWeapons_ex.ReloadProgress = function(itemstack, player)
	local meta = itemstack:get_meta()
	local pName = player:get_player_name()
	local tGun = core.registered_items[itemstack:get_name()]
	local currStage = meta:get_int("ReloadStage")
	if tGun.ReloadStages and meta:get_int("ReloadStage")<#tGun.ReloadStages then
		meta:set_int("ReloadStage",currStage+1)
		--meta:set_string("inventory_image", tGun.ReloadStages[currStage+1].texture or "")
		itemstack = RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG=tGun.ReloadStages[currStage+1].texture or nil })


		RWeapons_ex.ReloadDelays[player:get_player_name()] = os.clock() + tGun.ReloadStages[currStage+1].delay
		player:set_wielded_item(itemstack)
	else
		if tGun.IsSingleLoaded then
			local GunAmmo = RWeapons_ex.GetGunAmmo(itemstack)
			local countedAmmo = RWeapons_ex.CountItem(player,GunAmmo.name)
			if GunAmmo.max > GunAmmo.count and countedAmmo>0 then
				local inv = player:get_inventory()
				RWeapons_ex.ConsumeAmmo(player,GunAmmo.name,1,{})
				countedAmmo = countedAmmo - 1
				meta:set_int("AmmoLeft",GunAmmo.count+1)
				RWeapons_ex.ReloadDelays[player:get_player_name()] = os.clock() + (RWeapons_ex.GetRangedCaps(player).SingleLoadDelay or tGun.ReloadStages[currStage].delay)
				RWeapons_ex.UpdateAmmoRes(player,countedAmmo,GunAmmo.name)
 
			if rSettings_gunAmmoDisp == true then
				itemstack = RWeapons_ex.UpdateStackAmmoCount(itemstack,player,GunAmmo.count+1)
			else
				RWeapons_ex.UpdateAmmoCount(player,GunAmmo.count+1)
			end
				player:set_wielded_item(itemstack)
				if tGun.SingleLoadSound then
					local loadSound = tGun.SingleLoadSound
					core.sound_play(loadSound.name, {
						object = player, 
						gain = loadSound.gain or 0.5, 
						pitch = 0.95 + (math.random(0,10)/100),
						max_hear_distance = loadSound.dist or 32,
					}, true) 
				end
				RWeapons_ex.SetAnim(player,{name="load",timerMult = RWeapons_ex.GetRangedCaps(player).SingleLoadDelay or tGun.ReloadStages[currStage].delay})
				return
			else
				--meta:set_string("inventory_image", "")
				player:set_wielded_item(RWeapons_ex.ReloadedGun(itemstack, player))
				--RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{NoReturn=true})
			end
		
				else
				--meta:set_string("inventory_image", "")
				--RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{NoReturn=true})

		local isSneak = RWeapons_ex.Sneaking[pName]
		RWeapons_ex.SetAnim(player,{name= isSneak and "aim" or "idle",timerMult = 1.0})

				player:set_wielded_item(RWeapons_ex.ReloadedGun(itemstack, player))
				end
	end
	if tGun.ReloadStages and tGun.ReloadStages[currStage] and tGun.ReloadStages[currStage].sound then
		local rSound = tGun.ReloadStages[currStage].sound
		core.sound_play(rSound.name, {
			object = player, 
			gain = rSound.gain or 0.5, 
			pitch = 0.9 + (math.random(0,20)/100),
			max_hear_distance = rSound.dist or 32,
		}, true) 
	end
end
RWeapons_ex.CooldownProgress = function(itemstack, player)
	local meta = itemstack:get_meta()
	local tGun = core.registered_items[itemstack:get_name()]
	local currStage = meta:get_int("CooldownStage")

	if tGun.CooldownStages and tGun.CooldownStages[currStage] then
	if tGun.CooldownStages[currStage].sound then
		local rSound = tGun.CooldownStages[currStage].sound
		core.sound_play(rSound.name, {
			object = player, 
			gain = rSound.gain or 0.5, 
			pitch = 0.9 + (math.random(0,20)/100),
			max_hear_distance = rSound.dist or 32,
		}, true) 
	end
	if tGun.CooldownStages[currStage].casing and meta:get_string("AmmoName") then
			local ammoDef = core.registered_items[meta:get_string("AmmoName")]
			if ammoDef and ammoDef.casing and meta:get_int("CasingAMT") > 0 then
			meta:set_int("CasingAMT",meta:get_int("CasingAMT")-1) 
			RWeapons_ex.EjectCasing(player,ammoDef.casing,{LeaveBehind = true,ejectDist=0.675,rotate = 1,canBounce=true})
	end end
	end



	if tGun.CooldownStages and meta:get_int("CooldownStage")<#tGun.CooldownStages then
		meta:set_int("CooldownStage",currStage+1)
		--meta:set_string("inventory_image", tGun.CooldownStages[currStage+1].texture or "")
		RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG=tGun.CooldownStages[currStage+1].texture or ""})
		RWeapons_ex.Cooldowns[player:get_player_name()] = os.clock() + tGun.CooldownStages[currStage+1].delay
		player:set_wielded_item(itemstack)
	else
		--meta:set_string("inventory_image", "")
		RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{})
		meta:set_int("CooldownStage",0)
		player:set_wielded_item(itemstack)
	end
end

RWeapons_ex.ReloadedGun = function(itemstack, player)
			local inv = player:get_inventory()
			local meta = itemstack:get_meta()
			local tGun = core.registered_items[itemstack:get_name()]
			local SuitableAmmoName = meta:get_string("AmmoName")
			local tAmmo = core.registered_items[SuitableAmmoName]

		if not tGun.IsSingleLoaded then 
			local SuitableAmmoMax = meta:get_int("AmmoMax")
			local SuitableAmmoCount = RWeapons_ex.CountItem(player,SuitableAmmoName)
			local consOther = {}
			local maxAmmo = SuitableAmmoMax or 10
			local maxCapAmmo = SuitableAmmoMax or 10
				if RWeapons_ex.GetSpecialAmmo[SuitableAmmoName] and RWeapons_ex.GetSpecialAmmo[SuitableAmmoName].recheck then
				local rCheck = RWeapons_ex.GetSpecialAmmo[SuitableAmmoName].recheck(player,SuitableAmmoName)
					maxAmmo = rCheck.max
					maxCapAmmo = rCheck.maxCap or rCheck.max
					if rCheck.trueName then meta:set_string("AmmoTrueName",rCheck.trueName) consOther.trueName = rCheck.trueName end
				end
				if maxCapAmmo == 0 then 
					meta:set_string("AmmoTrueName","") 
					meta:set_string("AmmoName","") 
				end
			local loadedAmmo = 0
			if SuitableAmmoCount > maxCapAmmo then
					if RWeapons_ex.ConsumeAmmo(player,meta:get_string("AmmoName"),maxCapAmmo,consOther) then 
					loadedAmmo = maxCapAmmo 
					else
					meta:set_string("AmmoTrueName","") 
					meta:set_string("AmmoName","") 
					end
				SuitableAmmoCount = SuitableAmmoCount - maxCapAmmo
			else
				if RWeapons_ex.ConsumeAmmo(player,SuitableAmmoName,SuitableAmmoCount,consOther) then
					if SuitableAmmoName=="" and tGun.ammo[""] then
					loadedAmmo = SuitableAmmoMax
					else
						loadedAmmo = SuitableAmmoCount
						SuitableAmmoCount = 0
					end
				else
					meta:set_string("AmmoTrueName","") 
					meta:set_string("AmmoName","") 
				end
			end
			meta:set_int("AmmoLeft",loadedAmmo)
		
			if rSettings_gunAmmoDisp == true then
				itemstack = RWeapons_ex.UpdateStackAmmoCount(itemstack,player,meta:get_int("AmmoLeft")) 
			else
				RWeapons_ex.UpdateAmmoCount(player,meta:get_int("AmmoLeft"))
			end

			RWeapons_ex.UpdateAmmoRes(player,SuitableAmmoCount,meta:get_string("AmmoName"))
		end

				--meta:set_string("inventory_image", "")
				local IMGupd = {}
				if tAmmo and tGun.use_ammo_behind and tAmmo.BehindIMG then
				IMGupd.BehindIMG = tAmmo.BehindIMG 
				end

				--RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,IMGupd)
				meta:set_int("ReloadStage",0)
				itemstack = RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,IMGupd)
	return itemstack
end

---
--- item use funcs
---

function RWeapons_ex.ShootBow(player,wItem)
	local pName = player:get_player_name()
	local meta = wItem:get_meta()
	if RWeapons_ex.CanShoot(player) then
	if RWeapons_ex.wpnCharges[pName]>0 then
		local regItem = core.registered_items[wItem:get_name()]
		local ammoUse = meta:get_int("AmmoUse")

		local ammoStats = {} -- (tUsedAmmo and tUsedAmmo.AmmoCaps) or {}
		local ammo_name = meta:get_string("AmmoName")
		local tAmmo = core.registered_items[ammo_name]
	if RWeapons_ex.CountItem(player,tAmmo.name) >= ammoUse or (regItem.bowType and regItem.bowType=="crossbow") then
		if tAmmo and tAmmo.AmmoCaps then
			ammoStats = tAmmo.AmmoCaps
		end
		local tBowStats = RWeapons_ex.GetRangedCaps(player)
		local IgnNodes = {}
			if tBowStats.IgnoredNodes then
			for _,node in ipairs(tBowStats.IgnoredNodes) do
				IgnNodes[node]=true
			end end
			if ammoStats.IgnoredNodes then
			for _,node in ipairs(ammoStats.IgnoredNodes) do
				IgnNodes[node]=true
			end end
		local maxDraw = tBowStats.chargeTime or 1
		local IgnNodes = {}
			if tBowStats.IgnoredNodes then
			for _,node in ipairs(tBowStats.IgnoredNodes) do
				IgnNodes[node]=true
			end end
			if ammoStats.IgnoredNodes then
			for _,node in ipairs(ammoStats.IgnoredNodes) do
				IgnNodes[node]=true
			end end

		local PProps = {
			crit = 0,
			critMult = 2,
			damage = {},
			velocity = (tBowStats.velocity or 25) + (ammoStats.velocity or 0),
			mob_pen = (tBowStats.pen_mult_mob or 1.0) * (ammoStats.pen_mult_mob or 1.0),
			node_pen = (tBowStats.pen_mult_node or 1.0) * (ammoStats.pen_mult_node or 1.0),
			armor_pen = {}
		}
		if ammoStats.dmgMobTypes then PProps.dmgMobTypes = ammoStats.dmgMobTypes end
		for _,dmg in pairs(tBowStats.damage) do
			PProps.damage[_] = dmg
		end
		if ammoStats.damage then
		for _,dmg in pairs(ammoStats.damage) do
			PProps.damage[_] = (PProps.damage[_] and dmg + PProps.damage[_]) or dmg
		end end
		if ammoStats.armor_pen then
		for _,ap in pairs(ammoStats.armor_pen) do
			PProps.armor_pen[_] = (PProps.armor_pen[_] and (ap * (100-PProps.armor_pen[_])/100) + PProps.armor_pen[_] ) or ap
		end end
		if tBowStats.armor_pen then
		for _,ap in pairs(tBowStats.armor_pen) do
			PProps.armor_pen[_] = (PProps.armor_pen[_] and (ap * (100-PProps.armor_pen[_])/100) + PProps.armor_pen[_] ) or ap
		end end
		---------
		local canResidue = true
		local AmmoSaved = false
			if math.random(1,10000) <= ((tBowStats.AmmoSave or 0) + ((ammoStats.AmmoSave or 0) * (100-(tBowStats.AmmoSave or 0))/100))*100 then
				AmmoSaved = true
				canResidue = false
			end

		if rSettings_a_rec <= 0 then canResidue = false end

		local prjCount = ammoStats.projCount or 1
		for i=1,math.floor(prjCount * (tBowStats.projMult or 1)) do
		local projectile = RWeapons_ex.FireProjectile(wItem, player, {vel = PProps.velocity})
				if projectile then
					local projEnt = projectile:get_luaentity()
					local tUsedAmmo = core.registered_items[ammo_name]
					if tUsedAmmo then
							if tUsedAmmo.ShotEntInitProps then projectile:set_properties(tUsedAmmo.ShotEntInitProps)
							if ammoStats.visual_size then projEnt.InitSize = ammoStats.visual_size end end
						if i<=prjCount and tUsedAmmo.residue and canResidue and ((not tUsedAmmo.residueChance) or math.random(1,10000)<=(tUsedAmmo.residueChance*100) ) then
						projEnt.leftRes = tUsedAmmo.residue
						projEnt.resLevel = tUsedAmmo.residueLevel or 2
						end
					end
					if ammo_name ~= "" then
					projEnt.AmmoItem = ammo_name
					end
					projEnt.IgnoredNodes = IgnNodes
			local critCH = 0
				if ammoStats.crit then critCH = critCH + ammoStats.crit end
				if tBowStats.crit then critCH = critCH + tBowStats.crit end

				if ammoStats.critMult then PProps.critMult = PProps.critMult + ammoStats.critMult end
				if tBowStats.critMult then PProps.critMult = PProps.critMult + tBowStats.critMult end
			PProps.crit = critCH

			if ammoStats.cantFall then projEnt.cantFall = ammoStats.cantFall end
			projEnt.ricochet = ammoStats.ricochet or nil
			projEnt.ColNodes = ammoStats.ColNodes or nil
			if tBowStats.NoDamage or ammoStats.NoDamage then projEnt.NoDamage=true end
			projEnt.ColNodeGroups = tBowStats.ColNodeGroups or ammoStats.ColNodeGroups or nil
			projEnt.forceSurvive = ammoStats.forceSurvive or nil
			projEnt.OnNodeCol = ammoStats.OnNodeCol or nil
			projEnt.OnEntCol = tBowStats.OnEntCol or ammoStats.OnEntCol or nil
			projEnt.IgnoredNodes = IgnNodes
			if tBowStats.DPS_gain then PProps.DPS_gain = tBowStats.DPS_gain end

					projEnt.ProjProps = PProps
					projEnt.forceLoss = (ammoStats.forceLoss or 100) * (tBowStats.forceLossMult or 1)
					projEnt.force = 100*(RWeapons_ex.wpnCharges[pName]/maxDraw)
					if ammoStats.OnForceDepleted then projEnt.forceDepFunc = ammoStats.OnForceDepleted end
		local arrProps = tUsedAmmo.ShotEntInitProps or {glow=0,visual="mesh",textures = {"rangedweapons_arrow.png"},mesh="rw_arrow.obj",visual_size = {x=6.25,y=6.25,z=6.25},backface_culling=false}
				projectile:set_properties(arrProps)
				projEnt.ResProps = (arrProps)
				end
		end
		------
		RWeapons_ex.wpnCharges[pName] = 0 
		if tBowStats.shootSound then 
		core.sound_play(tBowStats.shootSound.name, {
			object = player, 
			gain = tBowStats.shootSound.gain or 1.0, 
			pitch = 0.9 + (math.random(0,20)/100),
			max_hear_distance = tBowStats.shootSound.dist or 24,
		}, true) 
		end
		player:set_fov(1,true,0.05)
			local setAnim = "shoot"
			local updateIMG = true
			if AmmoSaved==false then
				if regItem.bowType and regItem.bowType=="crossbow" then 
					meta:set_int("is_loaded",0) 
				end
				if (not regItem.bowType) or regItem.bowType and regItem.bowType~="crossbow" then
				RWeapons_ex.ConsumeAmmo(player,tAmmo.name,ammoUse,{})
				if ammoUse>0 then RWeapons_ex.UpdateAmmoRes(player,RWeapons_ex.CountItem(player,tAmmo.name),tAmmo.name) end
				RWeapons_ex.AddRecoil(player,-100)
				end
				meta:set_string("AmmoName","")
			else
				if regItem.bowType and regItem.bowType=="crossbow" then 
					RWeapons_ex.wpnCharges[pName] = 100
					setAnim = "aim"
					updateIMG = false
				end
			end
			if updateIMG==true then
			wItem = RWeapons_ex.UpdateWieldWeaponImage(player,wItem,{typeFunc = "default",DoReturn = true})
			end

		local bowDur = tBowStats.durability 
		local useDur = rSettings_gunDur
		local unbreak = 100+(tBowStats.unbreaking or 0)
		if useDur and bowDur and bowDur>0 and math.random(0,unbreak)<=100 then
			if (math.ceil(65535/bowDur) + wItem:get_wear() > 65535) then
				local pos = player:get_pos()
				local dir = player:get_look_dir()
				local bPos = {x=pos.x + dir.x,y=pos.y + 1.0 + dir.y,z=pos.z + dir.z}
				RWeapons_ex.SpawnProjBreakParticles(bPos,wItem:get_name())
			end
			wItem:add_wear(math.ceil(65535/bowDur))
		end
			RWeapons_ex.SetAnim(player,{name=setAnim})
			player:set_wielded_item(wItem)
		end

	end
	else RWeapons_ex.CancelBow(player,wItem)
	end
end

function RWeapons_ex.CancelBow(player,wItem)
	player:set_fov(1,true,0.05)
	local pName = player:get_player_name()
	local meta = wItem:get_meta()
	RWeapons_ex.wpnCharges[pName] = 0 
	meta:set_string("AmmoName","")
	RWeapons_ex.AddRecoil(player,-100)
	wItem = RWeapons_ex.UpdateWieldWeaponImage(player,wItem,{typeFunc = "default",DoReturn = true})
	RWeapons_ex.SetAnim(player,{name="idle"})
	player:set_wielded_item(wItem)
end

core.register_node("rangedweapons_ex_api:muzzleGlow", {
		light_source = 14,
		selection_box = {
			type = "fixed",
			fixed = {0,0,0,0,0,0}
		},
		drawtype = "airlike",
		walkable = false,
		buildable_to = true,
		pointable = false,
		paramtype = "light",
		on_timer = function(pos, elapsed, node, timeout)
			core.remove_node(pos)
		end
})

function RWeapons_ex.DoMuzzleFlash(player,params)
			local flPos = player:get_pos()
			local dir = player:get_look_dir()
	local maxL = params.flashLength or 6
	local maxS = params.flashSize or 2
	local flH = params.flashHeight or -0.05
	local flSD = params.flashSide or 0.1625
	local flDis = params.flashDist or 0.675
	local flT = params.flashTime or 0.1

	local dirD = (maxS/75)

	if flPos and dir then
			local pName = player:get_player_name()
			local eyeH = RWeapons_ex.eyeHs[pName] or 1.4
			local rDiv = params.rndDiv or 400
			flPos = {x=flPos.x+(math.random(-10,10)/rDiv),y=flPos.y+(math.random(-10,10)/rDiv),z=flPos.z+(math.random(-10,10)/rDiv)}

			flPos.y = flPos.y + flH + eyeH 
			flPos.x = flPos.x+(flDis* (dir.x+(dir.z*flSD)) )
			flPos.z = flPos.z+(flDis* (dir.z+(dir.x*-flSD)) )
			flPos.y = flPos.y+(flDis*dir.y)

		local headNode = core.get_node(flPos)
			if headNode.name == "air" then
				core.set_node(flPos,{name="rangedweapons_ex_api:muzzleGlow"})
				core.get_node_timer(flPos):start(0.25)
			elseif headNode.name == "rangedweapons_ex_api:muzzleGlow" then
				core.get_node_timer(flPos):start(0.25)
			end

		local pVel = player:get_velocity()
		pVel.y = pVel.y*0.5
	core.add_particle({
		velocity = pVel,
		pos = flPos,
		expirationtime = flT+0.0167,
		size = maxS*1.5,
		texture = {name=params.startTexture or "rangedweapons_muzzle_flash_start.png",blend = "clip"},
     		animation = {type="vertical_frames", aspect_w=8, aspect_h=8, length = flT+0.04,},
		glow = 15,
	})
	if maxL>0 then
	for i=1,maxL do
		flPos = {x=flPos.x+(dir.x*dirD),y=flPos.y+(dir.y*dirD),z=flPos.z+(dir.z*dirD)}
	core.add_particle({
		velocity = player:get_velocity(),
		pos = flPos,
		expirationtime = flT,
		size = maxS/(( ((maxL-1) / maxL) )+(i* (1/maxL) )),
		texture = {name=params.frontTexture or "rangedweapons_muzzle_flash_front.png",blend = "clip"},
     		animation = {type="vertical_frames", aspect_w=8, aspect_h=8, length = 0.025+flT,},
		glow = 15,
	})
	end
	end
	end
end


RWeapons_ex.ShootGun = function(itemstack, player, tUsedAmmo, ammoSaved)

		local pName = player:get_player_name()
		local tGunStats = RWeapons_ex.GetRangedCaps(player)
		local ammoStats = (tUsedAmmo and tUsedAmmo.AmmoCaps) or {NoVelocityStretch=true}


		local useRC = (ammoStats.usePureRC and (ammoStats.usePureRC=="forced" and true) or (ammoStats.usePureRC=="optional" and rSettings_PureRC)) or false

		local IgnNodes = {}
			if tGunStats.IgnoredNodes then
			for _,node in ipairs(tGunStats.IgnoredNodes) do
				IgnNodes[node]=true
			end end
			if ammoStats.IgnoredNodes then
			for _,node in ipairs(ammoStats.IgnoredNodes) do
				IgnNodes[node]=true
			end end
		local PProps = {
			crit = 0,
			critMult = 2,
			damage = {},
			velocity = (tGunStats.velocity or 25) + (ammoStats.velocity or 0),
			RCrange = (tGunStats.RC_range or tGunStats.velocity or 25) + (ammoStats.RC_range or ammoStats.velocity or 0),
			mob_pen = (tGunStats.pen_mult_mob or 1.0) * (ammoStats.pen_mult_mob or 1.0),
			node_pen = (tGunStats.pen_mult_node or 1.0) * (ammoStats.pen_mult_node or 1.0),
			armor_pen = {}
		}
		if ammoStats.dmgMobTypes then PProps.dmgMobTypes = ammoStats.dmgMobTypes end
		for _,dmg in pairs(tGunStats.damage) do
			PProps.damage[_] = dmg
		end
		if ammoStats.damage then
		for _,dmg in pairs(ammoStats.damage) do
			PProps.damage[_] = (PProps.damage[_] and dmg + PProps.damage[_]) or dmg
		end end
		if ammoStats.armor_pen then
		for _,ap in pairs(ammoStats.armor_pen) do
			PProps.armor_pen[_] = (PProps.armor_pen[_] and (ap * (100-PProps.armor_pen[_])/100) + PProps.armor_pen[_] ) or ap
		end end
		if tGunStats.armor_pen then
		for _,ap in pairs(tGunStats.armor_pen) do
			PProps.armor_pen[_] = (PProps.armor_pen[_] and (ap * (100-PProps.armor_pen[_])/100) + PProps.armor_pen[_] ) or ap
		end end
		---------
			if rSettings_MuzzleFlash and tGunStats.muzzleFlash then
			RWeapons_ex.DoMuzzleFlash(player,tGunStats.muzzleFlash)
			end
		for i=1,(ammoStats.projCount or 1) * (tGunStats.projMult or 1) do
		local projectile = useRC and {fakeEnt={IsRcProj = true, force=100,LastNodeName="",hasHit=0,owner = player},RCrange = PProps.RCrange,vel = PProps.velocity} or RWeapons_ex.FireProjectile(itemstack, player, {vel = PProps.velocity})
		if projectile then
			local projEnt = useRC and projectile.fakeEnt or projectile:get_luaentity()
			if tUsedAmmo then
				if not projectile.fakeEnt then
					if tGunStats.ShotEntInitProps then projectile:set_properties(tGunStats.ShotEntInitProps) 
						if tGunStats.visual_size then projEnt.InitSize = tGunStats.visual_size end
					else
					if tUsedAmmo.ShotEntInitProps then projectile:set_properties(tUsedAmmo.ShotEntInitProps)
					if ammoStats.visual_size then projEnt.InitSize = ammoStats.visual_size end end
					end
				end
			local leaveRes = true
			if tUsedAmmo.SingleProjResidue and i~=1 then
				leaveRes = false
			end
		if ammoSaved == false and tUsedAmmo.residue and rSettings_a_rec > 0 and leaveRes==true and ((not tUsedAmmo.residueChance) or math.random(1,10000)<=(tUsedAmmo.residueChance*100) ) then
					projEnt.resLevel = tUsedAmmo.residueLevel or 3
					projEnt.leftRes = tUsedAmmo.residue
				end
			end
			local critCH = 0
				if ammoStats.crit then critCH = critCH + ammoStats.crit end
				if tGunStats.crit then critCH = critCH + tGunStats.crit end

				if ammoStats.critMult then PProps.critMult = PProps.critMult + ammoStats.critMult end
				if tGunStats.critMult then PProps.critMult = PProps.critMult + tGunStats.critMult end
			PProps.crit = critCH
			if ammoStats.cantFall then projEnt.cantFall = ammoStats.cantFall end
			projEnt.ricochet = tGunStats.ricochet or ammoStats.ricochet or nil
			projEnt.ColNodes = tGunStats.ColNodes or ammoStats.ColNodes or nil
			if tGunStats.NoDamage or ammoStats.NoDamage then projEnt.NoDamage=true end
			projEnt.ColNodeGroups = tGunStats.ColNodeGroups or ammoStats.ColNodeGroups or nil
			projEnt.forceSurvive = ammoStats.forceSurvive or nil
			projEnt.OnNodeCol = ammoStats.OnNodeCol or nil
			projEnt.OnEntCol = tGunStats.OnEntCol or ammoStats.OnEntCol or nil
			projEnt.IgnoredNodes = IgnNodes
			if tGunStats.DPS_gain then PProps.DPS_gain = tGunStats.DPS_gain end
			projEnt.ProjProps = PProps

			projEnt.VelSize = true
			if tGunStats.NoVelocityStretch or ammoStats.NoVelocityStretch then projEnt.VelSize=false end
				if ammoStats.IgnoreEnts or tGunStats.IgnoreEnts then projEnt.IgnoreEnts = true end

				if ammoStats.OnStep then 
				projEnt.StepFuncs = {}
				projEnt.StepFuncs["default"] = ammoStats.OnStep 
				end
				if tGunStats.OnProjStep then 
				if projEnt.StepFuncs==nil then projEnt.StepFuncs = {} end
				projEnt.StepFuncs[tGunStats.OnProjStep.name] = tGunStats.OnProjStep.func 
				end
			projEnt.forceLoss = (ammoStats.forceLoss or 100) * (tGunStats.forceLossMult or 1)
			if ammoStats.OnForceDepleted then projEnt.forceDepFunc = ammoStats.OnForceDepleted end
			if tGunStats.OnForceDepleted then projEnt.forceDepFunc = tGunStats.OnForceDepleted end
			if useRC then RWeapons_ex.PureRCshot(player,projectile) end
		end
		end
		local isSneak = RWeapons_ex.Sneaking[pName]
		RWeapons_ex.SetAnim(player,{name="shoot",timerMult = tGunStats.cooldown or 1.0,aftername = (isSneak and "aim" or "idle"),keepOverride = isSneak})
end


function RWeapons_ex.PureRCshot(player,rc_proj)
	local pName = player:get_player_name()
	local gunCaps = RWeapons_ex.GetRangedCaps(player)

	local weapon_acc = gunCaps.accuracy or 100
	local weapon_inaccuracy = RWeapons_ex.CalcInaccuracy(player)
	weapon_inaccuracy = weapon_inaccuracy + (RWeapons_ex.Recoils[player:get_player_name()]*(weapon_acc/200))
		local pos = player:get_pos()
		local ppos = player:get_pos()
		local dir = player:get_look_dir()
		local yaw = player:get_look_horizontal()
	if pos and ppos then
			--local eyeH = player:get_properties().eye_height
			local eyeH = RWeapons_ex.eyeHs[pName] or 1.4

			ppos.y = ppos.y + eyeH
			pos.y = pos.y + eyeH
			pos.x = pos.x+(1.0*dir.x)
			pos.z = pos.z+(1.0*dir.z)
			pos.y = pos.y+(1.0*dir.y)

	dir.x = dir.x + math.random(-weapon_inaccuracy,weapon_inaccuracy)/1000
	dir.y = dir.y + math.random(-weapon_inaccuracy,weapon_inaccuracy)/1000
	dir.z = dir.z + math.random(-weapon_inaccuracy,weapon_inaccuracy)/1000
local projVel = {x=dir.x*(rc_proj.RCrange or 50), y=dir.y*(rc_proj.RCrange or 50), z=dir.z*(rc_proj.RCrange or 50)}
	local shot_RC = core.raycast(pos,vector.add(pos, projVel), true, true)
			rc_proj.fakeEnt.StartPos = pos
			rc_proj.fakeEnt.EndPos = vector.add(pos, projVel)
			rc_proj.fakeEnt.lastpos = pos
	for InWay in shot_RC do
	if rc_proj.fakeEnt.hasHit == 0 then
		if InWay.type=="node" then
			local ptPos = core.get_pointed_thing_position(InWay,false)
			local altPos = core.get_pointed_thing_position(InWay,true)
			local tNode = core.get_node(ptPos)
			--rc_proj.fakeEnt.lastpos = ptPos
			if tNode then
			--RWeapons_ex.SpawnBlockColParticles(ptPos,tNode.name)
				rc_proj = RWeapons_ex.ProjectileBlockHitRC(rc_proj,ptPos,altPos,InWay.intersection_point)
				--core.chat_send_all(vector.distance(rc_proj.fakeEnt.StartPos, rc_proj.fakeEnt.EndPos).." "..vector.distance(rc_proj.fakeEnt.StartPos, ptPos))
			end
		end
		if (not rc_proj.fakeEnt.IgnoreEnts) and InWay and InWay.type=="object" and ((InWay.ref:get_luaentity() and not RWeapons_ex.ExcludedEntities[InWay.ref:get_luaentity().name]) or ((not InWay.ref:get_luaentity()) and (InWay.ref ~= rc_proj.fakeEnt.owner) )) then 
			--core.chat_send_all(InWay.ref:get_luaentity() and InWay.ref:get_luaentity().name or InWay.ref:get_player_name() )
			--if rc_proj.fakeEnt.owner then core.chat_send_all( rc_proj.fakeEnt.owner:get_player_name().."aaaaa") end
			local ptPos = core.get_pointed_thing_position(InWay,false)
			local altPos = core.get_pointed_thing_position(InWay,true)
			--rc_proj.fakeEnt.lastpos = ptPos
			RWeapons_ex.ProjectileEntHitRC(rc_proj,InWay.ref,ptPos,altPos,InWay.intersection_point)
		end

	end end
	--core.chat_send_all("sus")
end
end


RWeapons_ex.GunCheck_main = function(itemstack, player, pointed_thing)

	local meta = itemstack:get_meta()
	local ammo_name = (meta:get_string("AmmoTrueName")~="" and meta:get_string("AmmoTrueName")) or meta:get_string("AmmoName")
	if RWeapons_ex.CanShoot(player) and meta:get_int("AmmoLeft")>0 and (meta:get_int("AmmoLeft")>=meta:get_int("AmmoUse")) and meta:get_int("ReloadStage")==0 and meta:get_int("CooldownStage")==0 then
		local pName = player:get_player_name()
			if not RWeapons_ex.Cooldowns[pName] or RWeapons_ex.Cooldowns[pName]<os.clock() then
				-----
				local tUsedAmmo = core.registered_items[ammo_name]
				local rCaps = RWeapons_ex.GetRangedCaps(player)
	

				local AmmoAmmoSave = tUsedAmmo and tUsedAmmo.AmmoCaps and tUsedAmmo.AmmoCaps.AmmoSave or 0
				local GunAmmoSave = rCaps and rCaps.AmmoSave or 0
				local ammoSaved = false
				if math.random(1,10000) <= (GunAmmoSave + (AmmoAmmoSave * (100-GunAmmoSave)/100))*100 then
					ammoSaved = true
				end
				RWeapons_ex.ShootGun(itemstack, player, tUsedAmmo, ammoSaved)
				-----
				if ammoSaved==false then meta:set_int("AmmoLeft",meta:get_int("AmmoLeft")-meta:get_int("AmmoUse")) end
				itemstack = RWeapons_ex.AfterShoot(itemstack, player, pointed_thing, tUsedAmmo,ammoSaved)

			if rSettings_gunAmmoDisp == true then
				if ammoSaved==false then itemstack = RWeapons_ex.UpdateStackAmmoCount(itemstack,player,meta:get_int("AmmoLeft")) end
			else
				if ammoSaved==false then RWeapons_ex.UpdateAmmoCount(player,meta:get_int("AmmoLeft")) end
			end

				if meta:get_int("AmmoLeft")<meta:get_int("AmmoUse") then
					local gunDef = core.registered_items[itemstack:get_name()]
					if gunDef.OnMagEmpty then 
						local onEmpty = gunDef.OnMagEmpty(player,itemstack) 
						if onEmpty then itemstack = onEmpty end
					end
				end

			end 
		end
		return itemstack
end

RWeapons_ex.GunCheck_simple = function(itemstack, player, pointed_thing)

	local ammo_name = nil
	local ammo_use = 1
	local ammo_count = 0
	local meta = itemstack:get_meta()

	local pName = player:get_player_name()

	local regItem = core.registered_items[itemstack:get_name()]
	if regItem.ammo then 
		local getAmmo = RWeapons_ex.GetFirstAmmo(player,regItem.ammo)
		if getAmmo and getAmmo.count and getAmmo.count >= (getAmmo.use or 1) then
			ammo_name = getAmmo.name
			ammo_use = getAmmo.use
			ammo_count = getAmmo.count
			meta:get_string("AmmoName",getAmmo.name)
		end
	end
	if RWeapons_ex.CanShoot(player) and ammo_name and ammo_count >= ammo_use and meta:get_int("CooldownStage")==0 then
		local pName = player:get_player_name()
			if not RWeapons_ex.Cooldowns[pName] or RWeapons_ex.Cooldowns[pName]<os.clock() then
				-----
				local tUsedAmmo = core.registered_items[ammo_name]
				local rCaps = RWeapons_ex.GetRangedCaps(player)
	
				local AmmoAmmoSave = tUsedAmmo and tUsedAmmo.AmmoCaps and tUsedAmmo.AmmoCaps.AmmoSave or 0
				local GunAmmoSave = rCaps and rCaps.AmmoSave or 0
				local ammoSaved = false
				if math.random(1,10000) <= (GunAmmoSave + (AmmoAmmoSave * (100-GunAmmoSave)/100))*100 then
					ammoSaved = true
				end
				RWeapons_ex.ShootGun(itemstack, player, tUsedAmmo,ammoSaved)
				if ammoSaved==false and ammo_use>0 then RWeapons_ex.ConsumeAmmo(player,ammo_name,ammo_use,{}) end
				-----
				itemstack = RWeapons_ex.AfterShoot(itemstack, player, pointed_thing, tUsedAmmo, ammoSaved)
				if ammoSaved==false and ammo_use>0 then RWeapons_ex.UpdateAmmoRes(player,ammo_count - ammo_use,ammo_name) end
			end 
		end
		return itemstack
end

RWeapons_ex.GunOnUse = function(itemstack, player, pointed_thing)
			itemstack = RWeapons_ex.GunCheck_main(itemstack, player, pointed_thing)
			return itemstack
		end
RWeapons_ex.GunOnUseSimple = function(itemstack, player, pointed_thing)
			itemstack = RWeapons_ex.GunCheck_simple(itemstack, player, pointed_thing)
			return itemstack
		end


RWeapons_ex.BowCheck = function(itemstack, player)
	local pName = player:get_player_name()
	local meta = itemstack:get_meta()
	local regItem = core.registered_items[itemstack:get_name()]
	if regItem.ammo then 
		local getAmmo = RWeapons_ex.GetFirstAmmo(player,regItem.ammo)
		if getAmmo and getAmmo.count and getAmmo.count >= (getAmmo.use or 1) then
			meta:set_string("AmmoName",getAmmo.name)
			meta:set_string("AmmoUse",getAmmo.use)
			RWeapons_ex.stepPlayers[player:get_player_name()] = RWeapons_ex.MainStep_Bow
			local bCaps = RWeapons_ex.GetRangedCaps(player)
			RWeapons_ex.SetAnim(player,{name="charge",timerMult = bCaps.chargeTime or 1.0})
			return itemstack
		else
			return nil
		end
	end
end


RWeapons_ex.BowUse = function(itemstack, player, pointed_thing)
	local regItem = core.registered_items[itemstack:get_name()]
	if regItem.bowType and regItem.bowType=="crossbow" then
		local meta = itemstack:get_meta()
		if meta:get_int("is_loaded") > 0 then
			if RWeapons_ex.CanShoot(player) then RWeapons_ex.ShootBow(player,itemstack) end
		else
			local bCheck = RWeapons_ex.BowCheck(itemstack, player)
			if bCheck then
				return bCheck
			end
		end
	else
		local bCheck = RWeapons_ex.BowCheck(itemstack, player)
		if bCheck then
			return bCheck
		end
	end
end

RWeapons_ex.YeetUse = function(itemstack, player, pointed_thing)
	local rCaps = RWeapons_ex.GetRangedCaps(player)
	if itemstack:get_count() >= (rCaps.AmmoUse or 1) then
	if rCaps.chargeTime then
		RWeapons_ex.stepPlayers[player:get_player_name()] = RWeapons_ex.MainStep_yeet
		RWeapons_ex.SetAnim(player,{name="charge",timerMult = rCaps.chargeTime or 1.0})
	else
		if RWeapons_ex.CanShoot(player) then
		RWeapons_ex.yeet(itemstack, player)
			local pName = player:get_player_name()
			player:set_wielded_item(itemstack)
		end
	end
	end
end


RWeapons_ex.yeet = function(itemstack, player)
	local pName = player:get_player_name()
	local itmName = itemstack:get_name()
	local regItem = core.registered_items[itmName]
		if not RWeapons_ex.Cooldowns[pName] or RWeapons_ex.Cooldowns[pName]<os.clock() then
			local tYeetStats = RWeapons_ex.GetRangedCaps(player)
		if RWeapons_ex.CanShoot(player) and tYeetStats then
			local IgnNodes = {}
			if tYeetStats.IgnoredNodes then
			for _,node in ipairs(tYeetStats.IgnoredNodes) do
				IgnNodes[node]=true
			end end
			local PProps = {
				crit = 0,
				critMult = 2,
				damage = {},
				velocity = (tYeetStats.velocity or 25),
				mob_pen = (tYeetStats.pen_mult_mob or 10.0),
				node_pen = (tYeetStats.pen_mult_node or 1.0),
				armor_pen = {}
			}
			if tYeetStats.damage then
			for _,dmg in pairs(tYeetStats.damage) do
				PProps.damage[_] = dmg
			end end
		if tYeetStats.dmgMobTypes then PProps.dmgMobTypes = tYeetStats.dmgMobTypes end
		if tYeetStats.armor_pen then
		for _,ap in pairs(tYeetStats.armor_pen) do
			PProps.armor_pen[_] = (PProps.armor_pen[_] and (ap * (100-PProps.armor_pen[_])/100) + PProps.armor_pen[_] ) or ap
		end end


		local canResidue = true
		local AmmoSaved = false
			if math.random(1,10000) <= ((tYeetStats.AmmoSave or 0)*100) then
				AmmoSaved = true
				canResidue = false
			end
		if rSettings_a_rec <= 0 then canResidue = false end
			---------
			for i=1,tYeetStats.projCount or 1 do
			local projectile = RWeapons_ex.FireProjectile(itemstack, player, {vel = PProps.velocity})
			if projectile then
				local projEnt = projectile:get_luaentity()
						if tYeetStats.ShotEntInitProps then projectile:set_properties(tYeetStats.ShotEntInitProps)
						projEnt.ResProps = (tYeetStats.ShotEntInitProps)
						if tYeetStats.visual_size then projEnt.InitSize = ammoStats.visual_size end end
				if canResidue and regItem.residue and ((not regItem.residueChance) or math.random(1,10000)<=(regItem.residueChance*100) ) then
				projEnt.leftRes = regItem.residue
				projEnt.resLevel = regItem.residueLevel or 2
						if tYeetStats.SaveItemSTR then
							local dur = tYeetStats.durability
							local useDur = rSettings_gunDur
							local unbreak = 100+(tYeetStats.unbreaking or 0)
							if useDur and dur and dur>0 and math.random(0,unbreak)<=100 then
							if (math.ceil(65535/dur) + itemstack:get_wear() > 65535) then
								projEnt.leftRes = nil
							else
								itemstack:add_wear(math.ceil(65535/dur))
							end end
							projEnt.ItemSTR = itemstack:to_string()
						end
				end
					local yeetForce = 1
					if tYeetStats.chargeTime then
					yeetForce = RWeapons_ex.wpnCharges[pName]/tYeetStats.chargeTime 
					end
					PProps.crit = tYeetStats.crit or 0
					if tYeetStats.critMult then PProps.critMult = PProps.critMult + tYeetStats.critMult end

					projEnt.force = 100*yeetForce
					projEnt.IgnoredNodes = IgnNodes
					projEnt.AmmoItem = itmName
					projEnt.ProjProps = PProps
					projEnt.ricochet = tYeetStats.ricochet or nil
					if tYeetStats.NoDamage then projEnt.NoDamage=true end
					projEnt.ColNodes = tYeetStats.ColNodes or nil
					projEnt.ColNodeGroups = tYeetStats.ColNodeGroups or nil
					projEnt.forceSurvive = tYeetStats.forceSurvive or nil
					projEnt.OnNodeCol = tYeetStats.OnNodeCol or nil
					projEnt.OnEntCol = tYeetStats.OnEntCol or nil
					if tYeetStats.DPS_gain then PProps.DPS_gain = tYeetStats.DPS_gain end
					projEnt.forceLoss = (tYeetStats.forceLoss or 100) * (tYeetStats.forceLossMult or 1)
						if tYeetStats.OnStep then 
						projEnt.StepFuncs = {}
						projEnt.StepFuncs["default"] = tYeetStats.OnStep 
						end
					if regItem.RotDir then projEnt.RotDir = regItem.RotDir end
					if tYeetStats.OnForceDepleted then projEnt.forceDepFunc = tYeetStats.OnForceDepleted end
				end
				end
			-----
				local added_recoil = tYeetStats.recoil
				if tYeetStats.recoil then
					if RWeapons_ex.Sneaking[pName] then
					RWeapons_ex.AddRecoil(player,added_recoil*0.75)
					else
					RWeapons_ex.AddRecoil(player,added_recoil)
				end end
				if AmmoSaved==false then itemstack:take_item(tYeetStats.AmmoUse or 1) end
		---
		end
			if tYeetStats.cooldown then RWeapons_ex.Cooldowns[pName] = os.clock() + tYeetStats.cooldown end
			if regItem.ResetImage then
				itemstack:get_meta():set_string("inventory_image","")
			end
			return itemstack
		end	
end

function RWeapons_ex.UpdateAccMult(player,gunItem)
	local pName = player:get_player_name()
	if RWeapons_ex.LastWield[pName] and RWeapons_ex.LastWield[pName].stats then
		RWeapons_ex.LastWield[pName].stats.AccMult = 1.0
		local meta = gunItem:get_meta()
		if core.registered_items[meta:get_string("AmmoName")] then
			local ammoDef = core.registered_items[meta:get_string("AmmoName")]
			if ammoDef.AmmoCaps and ammoDef.AmmoCaps.acc_mult then
			RWeapons_ex.LastWield[pName].stats.AccMult = ammoDef.AmmoCaps.acc_mult
			end
		end
	end
	RWeapons_ex.AddRecoil(player,0)
end

---
--- item registration 
---

RWeapons_ex.RegisterBow = function(BowName,bowParams)

	local rgroups = {rw_archery = 1,digspeed_excluded = 1,weapon = 1}
	if bowParams.groups then
	for _,group in pairs(bowParams.groups) do
		rgroups[_] = group
	end
	end


local RegisterParams = {
	stack_max = 1,
	short_description = bowParams.desc or "IDFK",
	description = bowParams.desc or "IDFK",
	wield_scale = bowParams.wield_scale or {x=1.5,y=1.5,z=1.5},
	wieldPos = bowParams.wieldPos,
	wieldRot = bowParams.wieldRot,
	ranged_capabilities = {
		PermitTier = bowParams.PermitTier or 1,
		mobility = bowParams.mobility,
		IgnoredNodes = bowParams.IgnoredNodes,
		armor_pen = bowParams.armor_pen,
		AmmoSave = bowParams.AmmoSave,
		chargeTime = bowParams.chargeTime or 1,
		accuracy = bowParams.accuracy or 100,
		durability = bowParams.durability or 0,
		velocity = bowParams.velocity or 25,
		damage = bowParams.damage or {fleshy=1},
		shootSound = bowParams.shootSound,
		projMult = bowParams.projMult or 1,
		pen_mult_mob = bowParams.pen_mult_mob or 1.0,
		pen_mult_node = bowParams.pen_mult_node or 1.0,
		zoom = bowParams.aim_zoom or 1.25,
		crit = bowParams.crit,
		critMult = bowParams.critMult,
		OnProjStep = bowParams.OnProjStep,
		IgnoreEnts = bowParams.IgnoreEnts,
		ColNodes = bowParams.ColNodes,
		ColNodeGroups = bowParams.ColNodeGroups,
		NoDamage = bowParams.NoDamage,
		OnEntCol = bowParams.OnEntCol,
		OnForceDepleted = bowParams.OnForceDepleted,
	},
	range = 0,
	on_use = RWeapons_ex.BowUse,
	bowType = bowParams.bowType,
	ammo = bowParams.ammo,
	NoLoadedAmmo = true,
	NoArrowOverlay = bowParams.NoArrowOverlay,
	ChargeStages = bowParams.ChargeStages,
	inventory_image = bowParams.inventory_image,
	RW_EX_gunIcon = bowParams.gun_icon or bowParams.inventory_image or "rangedweapons_crude_bow.png",
	RW_EX_crosshair = bowParams.crosshair or "rangedweapons_crosshair.png",
	extra_desc = bowParams.extra_desc,
	RW_anim = bowParams.RW_anim or RWeapons_ex.commonAnims["bow"],
	groups = rgroups,
}	
RegisterParams.description = RWeapons_ex.CreateDescription(RegisterParams)
core.register_tool(BowName,RegisterParams)
end


RWeapons_ex.StartGunReload = function(itemstack, player, pointed_thing)
			local pName = player:get_player_name()
			local meta = itemstack:get_meta()
			local inv = player:get_inventory()
			local tGun = core.registered_items[itemstack:get_name()]
			if meta:get_int("ReloadStage") == 0 and meta:get_int("CooldownStage") == 0 then
			local rCaps = RWeapons_ex.GetRangedCaps(player)
			local GetGunAmmo = RWeapons_ex.GetGunAmmo(itemstack)
			local ChosenAmmo = RWeapons_ex.FindBestAmmo(RWeapons_ex.GetSuitableAmmo(player,tGun.ammo))
			---
			if GetGunAmmo.name ~= "" and tGun.IsSingleLoaded then
				if meta:get_int("AmmoLeft") <= 0 then
				meta:set_string("AmmoName",ChosenAmmo.name)
				end
				if ChosenAmmo.max then meta:set_int("AmmoMax",ChosenAmmo.max) end
				meta:set_int("AmmoUse",ChosenAmmo.use)
			else
				if RWeapons_ex.GetSpecialAmmo[GetGunAmmo.name] then
					local aName = (meta:get_string("AmmoTrueName") ~= "" and meta:get_string("AmmoTrueName")) or meta:get_string("AmmoName")
					local ULD = RWeapons_ex.GetSpecialAmmo[GetGunAmmo.name].unload(player,aName,GetGunAmmo.count)
					if aName~="" and ULD then inv:add_item("main",ULD) end
				else
					local ammoST = GetGunAmmo.name.." "..GetGunAmmo.count
					if GetGunAmmo.name~="" and inv:room_for_item("main",ammoST) then
					inv:add_item("main",ammoST)
					else
					if player:get_pos() and GetGunAmmo.name~="" then core.add_item(player:get_pos(),ammoST) end
					end
				end
				ChosenAmmo = RWeapons_ex.FindBestAmmo(RWeapons_ex.GetSuitableAmmo(player,tGun.ammo))
				meta:set_int("AmmoMax",ChosenAmmo.max or 0)
				meta:set_int("AmmoUse",ChosenAmmo.use or 0)
				meta:set_int("AmmoLeft",0)
				meta:set_string("AmmoName",ChosenAmmo.name)
				if ChosenAmmo.trueName then
					meta:set_string("AmmoTrueName",ChosenAmmo.trueName)
				else
					meta:set_string("AmmoTrueName","")
				end
				RWeapons_ex.UpdateAmmoRes(player,RWeapons_ex.CountItem(player,ChosenAmmo.name),meta:get_string("AmmoName"))

			if rSettings_gunAmmoDisp == true then
				itemstack = RWeapons_ex.UpdateStackAmmoCount(itemstack,player,0) 
			else
				RWeapons_ex.UpdateAmmoCount(player,0)
			end



			end 
			---
			RWeapons_ex.UpdateAccMult(player,itemstack)

			if rCaps and rCaps.unloadSound then 
			core.sound_play(rCaps.unloadSound.name, {
				object = player, 
				gain = rCaps.unloadSound.gain or 0.5, 
				pitch = 0.9 + (math.random(0,20)/100),
				max_hear_distance = rCaps.unloadSound.dist or 32,
			}, true) 
			end
			if rCaps.MagDropProps then
			RWeapons_ex.EjectCasing(player,"rangedweapons_ex_api:magazine",{rotate = 0.25,ejectY_add=-0.75,ejectDir=0.25,ejectDist=0.5,CasingEntInitProps=rCaps.MagDropProps})
			end
			if meta:get_string("sCasing") ~= "" then

					for i=1,meta:get_int("CasingAMT") do
					RWeapons_ex.EjectCasing(player,meta:get_string("sCasing"),{LeaveBehind = true,ejectDist=0.675,rotate = 1,canBounce=true})
					end
				meta:set_string("sCasing", "")
				meta:set_int("CasingAMT", 0)
			end


			meta:set_int("ReloadStage",1)
				if tGun.ReloadStages then
				RWeapons_ex.ReloadDelays[player:get_player_name()] = os.clock() + tGun.ReloadStages[1].delay
				itemstack = RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{MainIMG=tGun.ReloadStages[1].texture or nil })
			local isSneak = RWeapons_ex.Sneaking[pName]
			RWeapons_ex.SetAnim(player,{name="reload_start",timerMult = rCaps.ReloadTime or tGun.ReloadStages[1].delay,aftername = (isSneak and "aim" or "idle"),keepOverride = isSneak})
				end
			return itemstack
			end
			if meta:get_int("ReloadStage") ~= 0 then
				meta:set_int("ReloadStage",0)
					if meta:get_int("AmmoLeft") <= 0 then
						meta:set_string("AmmoTrueName","")
						meta:set_string("AmmoName","")
					end
				if tGun.ReloadStages and tGun.ReloadStages[#tGun.ReloadStages].sound then
				itemstack = RWeapons_ex.IMGupdateFuncs["default"](player,itemstack,{})
				local rSound = tGun.ReloadStages[#tGun.ReloadStages].sound
				core.sound_play(rSound.name, {
					object = player, 
					gain = rSound.gain or 0.5, 
					pitch = 0.9 + (math.random(0,20)/100),
					max_hear_distance = rSound.dist or 32,
				}, true) 
				end
				return itemstack
			end
end



RWeapons_ex.RegisterGun = function(GunName,gunParams)

local RLDtime = 0
if gunParams.ReloadStages then
	for _,stage in ipairs(gunParams.ReloadStages) do
	RLDtime = RLDtime + stage.delay
	end
end


	local rgroups = {firearm = 1,digspeed_excluded = 1,weapon = 1}
	if gunParams.groups then
	for _,group in pairs(gunParams.groups) do
		rgroups[_] = group
	end
	end
	if gunParams.groups==nil or gunParams.groups["rw_utility"] == nil then rgroups.rw_gun = 1 end

	if gunParams.gunType then rgroups["rw_"..gunParams.gunType] = 1 end

local RegisterParams = {
	stack_max= 1,
	short_description = gunParams.desc or "IDFK",
	description = gunParams.desc or "IDFK",
	wield_scale = gunParams.wield_scale or {x=1.5,y=1.5,z=1.5},
	wieldPos = gunParams.wieldPos,
	wieldRot = gunParams.wieldRot,
	range = 0,
	gunType = gunParams.gunType,
	defaultOverlays = gunParams.defaultOverlays,
	FullAuto = gunParams.FullAuto or false,
	AimOverlay = gunParams.AimOverlay,
	inventory_image = gunParams.inventory_image,
	--wield_image = "rangedweapons_invis.png",
	init_image = gunParams.init_image,
	NoLoadedAmmo = gunParams.IsSimpleGun and true or nil,
	_mcl_toollike_wield = true,
	groups = rgroups,
	use_ammo_behind = gunParams.use_ammo_behind,
	eject_casing = gunParams.eject_casing,
	IsSingleLoaded = gunParams.IsSingleLoaded,
	SingleLoadSound = gunParams.SingleLoadSound,
	storeCasing = gunParams.storeCasing,
	OnMagEmpty = gunParams.OnMagEmpty,
	RW_anim = gunParams.RW_anim,
	ranged_capabilities = {
		muzzleFlash = gunParams.muzzleFlash or nil,
		PermitTier = gunParams.PermitTier or 2,
		mobility = gunParams.mobility,
		ReloadTime = RLDtime,
		IgnoredNodes = gunParams.IgnoredNodes,
		cooldown = gunParams.CooldownStages and 1.0 or gunParams.cooldown or 0.0,
		accuracy = gunParams.accuracy or 100,
		armor_pen = gunParams.armor_pen,
		AmmoSave = gunParams.AmmoSave,
		durability = gunParams.durability or 0,
		pen_mult_mob = gunParams.pen_mult_mob or 1.0,
		pen_mult_node = gunParams.pen_mult_node or 1.0,
		recoil = gunParams.recoil or 0,
		zoom = gunParams.aim_zoom or 1.5,
		velocity = gunParams.velocity or 25,
		RC_range = gunParams.RC_range or 25,
		damage = gunParams.damage or {},
		forceLossMult = gunParams.forceLossMult or 1.0,
		shootSound = gunParams.shootSound,
		SingleLoadDelay = gunParams.SingleLoadDelay,
		unloadSound = gunParams.unloadSound,
		MagDropProps = gunParams.MagDropProps,
		DPS_gain = gunParams.DPS_gain,
		crit = gunParams.crit,
		critMult = gunParams.critMult,
		projMult = gunParams.projMult or 1,
		OnProjStep = gunParams.OnProjStep,
		IgnoreEnts = gunParams.IgnoreEnts,
		ShotEntInitProps = gunParams.ShotEntInitProps,
		visual_size = gunParams.visual_size,
		NoVelocityStretch = gunParams.NoVelocityStretch,
		ColNodes = gunParams.ColNodes,
		ColNodeGroups = gunParams.ColNodeGroups,
		NoDamage = gunParams.NoDamage,
		OnEntCol = gunParams.OnEntCol,
		OnForceDepleted = gunParams.OnForceDepleted,
	},
	--tool_capabilities = {
	--	full_punch_interval = gunParams.cooldown or 0.5,
	--	groupcaps = {
	--		accuracy = {times={[1]=gunParams.accuracy or 100}},
	--		durability = {uses=gunParams.durability or 0},
	--		recoil = {times={[1]=gunParams.recoil or 0}},
	--		zoom = {times={[1]=gunParams.aim_zoom or 1.5}},
	--	},
	--	damage_groups = gunParams.damage or {fleshy=5},
	--},
	RW_EX_sneakAccuracy_mult = gunParams.sneak_acc_mult or 3,
	Do_RW_EX_accuracy = true,
	Do_RW_EX_step = gunParams.IsSimpleGun and RWeapons_ex.MainStep_Gun_simple or RWeapons_ex.MainStep_Gun,
	ammo = gunParams.ammo,
	rld_mag_stage = gunParams.rld_mag_stage,
	CooldownStages = gunParams.CooldownStages,
	ReloadStages = gunParams.ReloadStages,
	extra_desc = gunParams.extra_desc,
	RW_EX_gunIcon = gunParams.gun_icon or gunParams.inventory_image or "rangedweapons_beretta.png",
	RW_EX_crosshair = gunParams.crosshair or "rangedweapons_crosshair.png",
	
		on_use = (not gunParams.FullAuto) and (gunParams.IsSimpleGun and RWeapons_ex.GunOnUseSimple or RWeapons_ex.GunOnUse) or nil,
		on_secondary_use = not gunParams.IsSimpleGun and RWeapons_ex.StartGunReload or nil,
}
RegisterParams.description = RWeapons_ex.CreateDescription(RegisterParams)
core.register_tool(GunName,RegisterParams)

end

--
-- Ammo/item check Stuff
--

RWeapons_ex.SpecialAmmoIcons = {
["battery"]="rangedweapons_ammoicon_battery.png",
}


RWeapons_ex.GetSpecialAmmo = {
["battery"] = 	{
		recheck = function(player,needAmmo)
			local inv = player:get_inventory()
			local toReturn = {max = 0,maxCap=0,trueName = ""}
			for _,ammoStack in ipairs(inv:get_list("main")) do
				local ammoName = ammoStack:get_name()
				if core.get_item_group(ammoName, "battery") > 0 and ammoStack:get_meta():get_int("ammo_cap") > toReturn.maxCap then
					local metaAmmo = ammoStack:get_meta():get_int("ammo_cap")
					toReturn.maxCap = metaAmmo
					toReturn.max = core.registered_items[ammoName].AmmoCaps and core.registered_items[ammoName].AmmoCaps.capacity or metaAmmo
					toReturn.trueName = ammoStack:get_name()
				end
			end
			return toReturn
		end,
		get = function(player,needAmmo)
			local inv = player:get_inventory()
			local toReturn = {name = "battery",params = {count = 0,index = 0,max = 0,maxCap=0,use = needAmmo.use or 1}}
			for _,ammoStack in ipairs(inv:get_list("main")) do
				local ammoName = ammoStack:get_name()
				if core.get_item_group(ammoName, "battery") > 0 and ammoStack:get_meta():get_int("ammo_cap") > toReturn.params.maxCap then
					local metaAmmo = ammoStack:get_meta():get_int("ammo_cap")
					toReturn.maxCap = metaAmmo
					toReturn.params.max = core.registered_items[ammoName].AmmoCaps and core.registered_items[ammoName].AmmoCaps.capacity or metaAmmo
					toReturn.params.count = metaAmmo
					toReturn.params.index = _
					toReturn.params.trueName = ammoStack:get_name()
				end
			end
			return toReturn
		end,
		consume = function(player,count,other)
			local inv = player:get_inventory()
			for _,ammoStack in ipairs(inv:get_list("main")) do
				if count > 0 and core.get_item_group(ammoStack:get_name(), "battery") >= 1 and ammoStack:get_meta():get_int("ammo_cap")==count and other.trueName == ammoStack:get_name() then
					inv:set_stack("main", _, "")
					return true
				end
			end
			return false
		end,
		count = function(player)
			local inv = player:get_inventory()
			local toReturn = 0
			for _,ammoStack in ipairs(inv:get_list("main")) do
				if core.get_item_group(ammoStack:get_name(), "battery") > 0 then
					toReturn = toReturn + ammoStack:get_meta():get_int("ammo_cap")
				end
			end
			return toReturn
		end,
		unload = function(player,AmmoName,count)
			local inv = player:get_inventory()
			local CreateBTR = ItemStack(AmmoName)
			local meta = CreateBTR:get_meta()
			meta:set_int("ammo_cap",count)
			CreateBTR = RWeapons_ex.CreateAmmoContainerDesc(CreateBTR)
			
			return CreateBTR 
		end,
		},
}



RWeapons_ex.ConsumeAmmo = function(player,ammo,count,other)
	if RWeapons_ex.GetSpecialAmmo[ammo] then 
		return RWeapons_ex.GetSpecialAmmo[ammo].consume(player,count,other)
	else
		local inv = player:get_inventory()
		if ammo ~= "" then inv:remove_item("main",ammo.." "..count) end
		return true
	end
end

RWeapons_ex.GetFirstAmmo = function(player,AmmoTAB)
	local inv = player:get_inventory()
	local foundAmmo = {}

	for _,ammoStack in ipairs(inv:get_list("main")) do
	if foundAmmo.name == nil then
		for a,needAmmo in pairs(AmmoTAB) do
		if a~="" then
		if string.find(a, "group:") then
			local ammoGroup = string.gsub(a,"group:","")
			if core.get_item_group(ammoStack:get_name(), ammoGroup) > 0 and ammoStack:get_count()>=needAmmo.use then
				foundAmmo = {name = ammoStack:get_name(),count = ammoStack:get_count(),max = (needAmmo.max or 1),use = (needAmmo.use or 1)}
			end
		else
			if ammoStack:get_name() == a then 
				foundAmmo = {name = ammoStack:get_name(),count = ammoStack:get_count(),max = (needAmmo.max or 1),use = (needAmmo.use or 1)}
			end
		end end
		end
	else
		if ammoStack:get_name() == foundAmmo.name then 
		foundAmmo.count = foundAmmo.count + ammoStack:get_count() 
		end
	end
	end
	if foundAmmo.name == nil and AmmoTAB[""] then
		foundAmmo = {name = "",count = 0,max = 0,use = 0}
	end

	return foundAmmo
end




RWeapons_ex.GetSuitableAmmo = function(player,AmmoTAB)
	local inv = player:get_inventory()
		local foundAmmos = {}
	local emptyAmmoUse = true
	for a,needAmmo in pairs(AmmoTAB) do
		if RWeapons_ex.GetSpecialAmmo[a] then
			local got = RWeapons_ex.GetSpecialAmmo[a].get(player,needAmmo)
			if got then foundAmmos[got.name] = got.params end
		else
		-----------
		if a~= "" then
		if string.find(a, "group:") then
			local ammoGroup = string.gsub(a,"group:","")
			for _,ammoStack in ipairs(inv:get_list("main")) do
				if core.get_item_group(ammoStack:get_name(), ammoGroup) > 0 then
					if foundAmmos[ammoStack:get_name()] == nil then 
						foundAmmos[ammoStack:get_name()] = {count=0,max=needAmmo.max or 1,use = needAmmo.use or 1} end
					foundAmmos[ammoStack:get_name()].count = (foundAmmos[ammoStack:get_name()].count) + ammoStack:get_count()
					emptyAmmoUse = false
				end
			end
		else
			for _,ammoStack in ipairs(inv:get_list("main")) do
				if ammoStack:get_name() == a then
				if foundAmmos[ammoStack:get_name()] == nil then foundAmmos[ammoStack:get_name()] = {count=0,max=needAmmo.max or 1,use=needAmmo.use or 1} end
				foundAmmos[ammoStack:get_name()].count = (foundAmmos[ammoStack:get_name()].count) + ammoStack:get_count()
				emptyAmmoUse = false
				end
			end
		end
		end
		---------------
		end
	end
	if emptyAmmoUse == true and AmmoTAB[""] then foundAmmos[""] = {count = 0,max=AmmoTAB[""].max,use=AmmoTAB[""].use} end
	return foundAmmos
end




RWeapons_ex.FindBestAmmo = function(suitableAmmo)
	local found = {count = 0,name = "",max=0,use=1}
	for _,ammo in pairs(suitableAmmo) do
		if ammo.count>=found.count then
			found.count = ammo.count
			found.name = _
			found.max = ammo.max
			if ammo.use then found.use = ammo.use end
			if ammo.index then found.index = ammo.index end
			if ammo.trueName then found.trueName = ammo.trueName end
		end
	end
	return found
end
RWeapons_ex.CountItem = function(player,itemName)

			if RWeapons_ex.GetSpecialAmmo[itemName] then
			return RWeapons_ex.GetSpecialAmmo[itemName].count(player)
			end

	local count = 0
	local inv = player:get_inventory()
	for _,ammoStack in ipairs(inv:get_list("main")) do
		if ammoStack:get_name()==itemName then
		count = count + ammoStack:get_count()
		end
	end
	return count
end


RWeapons_ex.CountMaterial = function(player,itemName)
	local inv = player:get_inventory()
	local foundMat = 0
	for _,mStack in ipairs(inv:get_list("main")) do
		local sName = mStack:get_name()
		if itemName and string.find(itemName, "group:") then
			local mGroup = string.gsub(itemName,"group:","")
				if core.get_item_group(sName, mGroup) > 0 then
				foundMat = foundMat + mStack:get_count()
				end
		else
				if sName == itemName then 
				foundMat = foundMat + mStack:get_count()
				end
		end 
	end
	return foundMat
end

RWeapons_ex.ConsumeMaterial = function(player,itemName,amount)
	local inv = player:get_inventory()
	for _,mStack in ipairs(inv:get_list("main")) do
		local sName = mStack:get_name()
		if string.find(itemName, "group:") then
			local mGroup = string.gsub(itemName,"group:","")
				if core.get_item_group(sName, mGroup) > 0 then
					local qnt = mStack:get_count()
						if qnt < amount then
						inv:remove_item("main",sName.." "..qnt)
						amount = amount-qnt
						else
						inv:remove_item("main",sName.." "..amount)
						amount = 0
						end
				end
		else
				if sName == itemName then 
					local qnt = mStack:get_count()
						if qnt < amount then
						inv:remove_item("main",sName.." "..qnt)
						amount = amount-qnt
						else
						inv:remove_item("main",sName.." "..amount)
						amount = 0
						end
				end
		end 
	end
end

---
--- crafting system
---

RWeapons_ex.CraftStatsSaves = {}

function RWeapons_ex.GenerateCraftStats(itemName)
	local genDesc = ""
	if core.registered_items[itemName] then
		local regItem = core.registered_items[itemName]
		local rStats = regItem.ranged_capabilities
		local aStats = regItem.AmmoCaps

	if rStats then
		if rStats.damage and rStats.damage.fleshy then genDesc = (genDesc.."Ranged Damage: "..rStats.damage.fleshy.."\n") end
		if rStats.damage and rStats.damage.knockback then genDesc = (genDesc.."Knockback: "..rStats.damage.knockback.."\n") end
		if rStats.velocity then genDesc = (genDesc.."Velocity: "..rStats.velocity.."\n") end
		if rStats.accuracy then genDesc = (genDesc.."Accuracy: "..rStats.accuracy.."\n") end
		if rStats.recoil then genDesc = (genDesc.."Recoil: "..rStats.recoil.."\n") end
		if rStats.zoom then genDesc = (genDesc.."Aim Zoom: "..rStats.zoom.."x\n") end
		if regItem.RW_EX_sneakAccuracy_mult then genDesc = (genDesc.."Aim Accuracy Multiplier: "..regItem.RW_EX_sneakAccuracy_mult.."x\n") end
		if rStats.forceLossMult then genDesc = (genDesc.."Force Loss Multiplier: "..rStats.forceLossMult.."x\n") end
		if rStats.mobility then genDesc = (genDesc.."Mobility: "..rStats.mobility.."\n") end
	if regItem.CooldownStages then
		local cDown = 0
		for _,cd in ipairs(regItem.CooldownStages) do
		cDown = cDown + cd.delay
		end
		genDesc = (genDesc.."Cooldown: "..(cDown).." sec\n") 
	else
		if rStats.cooldown then
		genDesc = (genDesc.."Cooldown: "..(rStats.cooldown).." sec\n")  
		end
	end
	if regItem.ReloadStages then
		local cDown = 0
		for _,cd in ipairs(regItem.ReloadStages) do
		cDown = cDown + cd.delay
		end
		genDesc = (genDesc.."Reload Delay: "..(cDown).." sec\n") 
	end
		if rStats.crit then genDesc = (genDesc.."Crit Chance: "..rStats.crit.."%\n") end
		if rStats.critMult then genDesc = (genDesc.."Crit Multiplier: "..rStats.critMult.."x\n") end
		if rStats.DPS_gain and rStats.DPS_gain.fleshy then genDesc = (genDesc.."Projectile Flight DPS Gain: "..rStats.DPS_gain.fleshy.."\n") end
		if rStats.pen_mult_mob then genDesc = (genDesc.."Entity Penetration: "..rStats.pen_mult_mob.."x\n") end
		if rStats.pen_mult_node then genDesc = (genDesc.."Node Penetration: "..rStats.pen_mult_node.."x\n") end
		if rStats.durability then genDesc = (genDesc.."Durability: "..rStats.durability.."\n") end
		if rStats.projMult then genDesc = (genDesc.."Projectile Multiplier: "..rStats.projMult.."x\n") end
		if (not core.get_modpath("mcl_core")) and rStats.armor_pen and rStats.armor_pen.fleshy then genDesc = (genDesc.."Armor Penetration: "..rStats.armor_pen.fleshy.."%\n") end
		if rStats.AmmoSave then genDesc = (genDesc..rStats.AmmoSave.."% chance not to consume ammo\n") end
		if regItem.ammo then
			local ammoSTR = "Ammo: \n"
			for aName,aDets in pairs(regItem.ammo) do
				local ammoName = ""
				if RWeapons_ex.AmmoGroupNames[string.gsub(aName,"group:","")] then 
					ammoName = "     "..RWeapons_ex.AmmoGroupNames[string.gsub(aName,"group:","")]
				else
					if core.registered_items[aName] then
					local tItem = core.registered_items[aName]
					ammoName = "     "..(tItem.short_description or tItem.description or "IDK")
					end
				end
				ammoSTR = ammoSTR..ammoName
				if aDets.max and aDets.max~=0 then ammoSTR=(ammoSTR.." ("..aDets.max..")") end
				if aDets.use and aDets.use>1 then ammoSTR=(ammoSTR.." x"..aDets.use) end
				ammoSTR = ammoSTR.."\n"
			end
			genDesc = (genDesc..ammoSTR)

		end
		if regItem.FullAuto then genDesc = (genDesc.."Full-Auto\n") end
	end
	if aStats then
		if aStats.damage and aStats.damage.fleshy then genDesc = (genDesc.."Ranged Damage: "..aStats.damage.fleshy.."\n") end
		if aStats.damage and aStats.damage.knockback then genDesc = (genDesc.."Knockback: "..aStats.damage.knockback.."\n") end
		if aStats.crit then genDesc = (genDesc.."Crit Chance: "..aStats.crit.."%\n") end
		if aStats.critMult then genDesc = (genDesc.."Crit Multiplier: "..aStats.critMult.."x\n") end
		if aStats.velocity then genDesc = (genDesc.."Velocity: "..aStats.velocity.."\n") end
		if aStats.forceLoss then genDesc = (genDesc.."Flight Force Loss: "..aStats.forceLoss.."%\n") end
		if aStats.pen_mult_mob then genDesc = (genDesc.."Entity Penetration: "..aStats.pen_mult_mob.."x\n") end
		if aStats.pen_mult_node then genDesc = (genDesc.."Node Penetration: "..aStats.pen_mult_node.."x\n") end
		if aStats.acc_mult then genDesc = (genDesc.."Accuracy Multiplier: "..aStats.acc_mult.."x\n") end
		if aStats.AmmoSave then genDesc = (genDesc..aStats.AmmoSave.."% chance not to consume ammo\n") end
		if aStats.capacity then genDesc = (genDesc.."MAX Capacity: "..aStats.capacity.."\n") end
		if (not core.get_modpath("mcl_core")) and aStats.armor_pen and aStats.armor_pen.fleshy then genDesc = (genDesc.."Armor Penetration: "..aStats.armor_pen.fleshy.."%\n") end
	end
	if regItem.extra_desc then genDesc = (genDesc..regItem.extra_desc.."\n") end
	end
		
	return genDesc
end

function RWeapons_ex.CtgForm(CraftsName,idx)
		local barLenght = 0
	if #RWeapons_ex.crafts_data[CraftsName]>10 then
		barLenght = #RWeapons_ex.crafts_data[CraftsName]-10
	end

	local tForm = 
		"formspec_version[2]"..
		"size[8.75,12]"..
		"background9[1,1.25;6,10;rangedweapons_inv_inside.png;false;4]"..
		"scrollbaroptions[max="..barLenght..";smallstep=1;largestep=10]"..
		"scrollbar[7,1.25;0.75,10;vertical;ctgScroll;"..idx.."]"..
		"label[2.5,0.75;Select Crafting Category]"

	for i=1,10 do
	if RWeapons_ex.crafts_data[CraftsName][i+idx] then
		local tCTG = RWeapons_ex.crafts_data[CraftsName][i+idx]
		tForm = tForm.."button[1,"..(i+0.25)..";6,1.0;"..(i+idx)..";"..(tCTG.name).."]"

		if tCTG.icon then
		tForm = tForm.."item_image[1,"..(i+0.25)..";1,1;"..tCTG.icon.."]"
		end
	end end

	return tForm
end

RWeapons_ex.InfoPageIMG = "rangedweapons_inv_infopage.png"
	if core.get_modpath("mcl_core") then RWeapons_ex.InfoPageIMG = "rangedweapons_inv_infopage_mcl.png" end

function RWeapons_ex.MakeFormOptions(player,idx)
	local name = player:get_player_name()
	local ctgIDX = 1
	local CrfName = RWeapons_ex.formsData[name] and RWeapons_ex.formsData[name].CraftsName or "idk"
	if RWeapons_ex.formsData[name] and RWeapons_ex.formsData[name].ctg_index then
		ctgIDX = RWeapons_ex.formsData[name].ctg_index
	end

	if RWeapons_ex.crafts_data[CrfName]==nil then
		return RWeapons_ex.dragonCheck
	end


		local barLenght = 0
	if #RWeapons_ex.crafts_data[CrfName][ctgIDX].crafts>10 then
		barLenght = #RWeapons_ex.crafts_data[CrfName][ctgIDX].crafts-10
	end

	local tForm = 
		"scrollbaroptions[max="..barLenght..";smallstep=1;largestep=10]"..
		"scrollbar[7,1.25;0.75,10;vertical;craftScroll;"..idx.."]"
		for i=1,10 do
		if RWeapons_ex.crafts_data[CrfName][ctgIDX].crafts[i+idx] then
			local tCraft = RWeapons_ex.crafts_data[CrfName][ctgIDX].crafts[i+idx]
			local tItem = core.registered_items[tCraft.item]
			local FinalItem = tCraft.item
			if tCraft.amount then FinalItem = (tCraft.item.." "..tCraft.amount) end


			tForm = tForm..
				"button[1,"..(i+0.25)..";6,1.0;"..(i+idx)..";"..(tItem and (tItem.short_description or tItem.description) or "idk").."]"..
				"item_image[1,"..(i+0.25)..";1,1;"..FinalItem.."]"
			
		end end
			if RWeapons_ex.formsData[name] and RWeapons_ex.formsData[name].craft_index and 
			RWeapons_ex.crafts_data[CrfName][ctgIDX].crafts[RWeapons_ex.formsData[name].craft_index] then
				local tCraft = RWeapons_ex.crafts_data[CrfName][ctgIDX].crafts[RWeapons_ex.formsData[name].craft_index]
				local tItem = core.registered_items[tCraft.item]
				local FinalItem = tCraft.item
				local craftResDesc = ""
					if RWeapons_ex.CraftStatsSaves[FinalItem] then
						craftResDesc = RWeapons_ex.CraftStatsSaves[FinalItem]
					else
						local genDesc = RWeapons_ex.GenerateCraftStats(FinalItem)
						craftResDesc = genDesc
						RWeapons_ex.CraftStatsSaves[FinalItem]=genDesc
					end
				if tCraft.amount then FinalItem = (tCraft.item.." "..tCraft.amount) end
				tForm = tForm.."item_image[9.0,1.75;3,3;"..FinalItem.."]"..
						"label[9,1.75;"..(tItem and (tItem.short_description or tItem.description)  or "idk").."]"..
						"background9[14,0;6,12;"..RWeapons_ex.InfoPageIMG..";false;8]"..
						"style_type[label;noclip=true]"..
						"label[14.5,0.5;"..(craftResDesc).."]"
						
				
					local shiftX = 0
					local shiftY = 0
				for _,material in ipairs(tCraft.recipe) do
					local matIcn = material[1] or ""
						local regMat = core.registered_items[matIcn]
					local matDesc = regMat and (regMat.short_description or regMat.description) or ""
						
					if RWeapons_ex.matGroups[string.gsub(matIcn,"group:","")] then 
						local matName = string.gsub(matIcn,"group:","")
						matIcn = RWeapons_ex.matGroups[matName] 
						matDesc = "Any item belonging to '"..matName.."' group"
					end

					local matQNT = RWeapons_ex.CountMaterial(player,material[1])
					local resClr = "#ffffff"
					if matQNT<material[2] then resClr = "#ff0000" end
					tForm = tForm.."item_image["..(8.5+shiftX)..","..(6+shiftY)..";1,1;"..matIcn.."]"..
							"label["..(8.5+shiftX)..","..(6.75+shiftY)..";"..core.colorize(resClr,matQNT.."/"..material[2]).."]"..
							"tooltip["..(8.5+shiftX)..","..(6+shiftY)..";1,1;"..matDesc.."]"

					shiftX = shiftX + 1
					if shiftX>=4 then
						shiftX = 0
						shiftY = shiftY+1
					end
				end
			end


		if RWeapons_ex.formsData[name] == nil then
		RWeapons_ex.formsData[name] = {}
		end
		RWeapons_ex.formsData[name].CraftScrollIDX = idx
	return tForm
end



core.register_on_player_receive_fields(function(player, formname, fields)
local name = player:get_player_name()
if formname == "rw_ex_realguns:craft_menu" then
	local CrfName = RWeapons_ex.formsData[name] and RWeapons_ex.formsData[name].CraftsName or "idk"

	if fields["craftScroll"] and string.find(fields["craftScroll"],"CHG:") then
	local strNum = string.gsub(fields["craftScroll"],"CHG:","")
		local name = player:get_player_name()
		core.show_formspec(name,"rw_ex_realguns:craft_menu", RWeapons_ex.craftBGform..""..RWeapons_ex.MakeFormOptions(player,tonumber(strNum)))
	end

	local craftID = 0
		for _,ID in pairs(fields) do
			local tn = tonumber(_)
			if tn then craftID=tn end
		end
		if RWeapons_ex.formsData[name] == nil then
		RWeapons_ex.formsData[name] = {}
		end
		if craftID~=0 then RWeapons_ex.formsData[name].craft_index = craftID end

	if craftID~=0 and not fields.quit then
		local ScrollIDX = RWeapons_ex.formsData[name] and RWeapons_ex.formsData[name].CraftScrollIDX or 0
		core.show_formspec(name,"rw_ex_realguns:craft_menu", RWeapons_ex.craftBGform..""..RWeapons_ex.MakeFormOptions(player,ScrollIDX  ))
	end

	if fields["do_craft"] and RWeapons_ex.crafts_data[CrfName] then

		local cIDX = RWeapons_ex.formsData[name].craft_index
		local ctgIDX = RWeapons_ex.formsData[name].ctg_index
		if RWeapons_ex.crafts_data[CrfName][ctgIDX] and RWeapons_ex.crafts_data[CrfName][ctgIDX].crafts[cIDX] then
			local tCraft = RWeapons_ex.crafts_data[CrfName][ctgIDX].crafts[cIDX] 
			local craftFail = 0
			for _,rcp in ipairs(tCraft.recipe) do
				if RWeapons_ex.CountMaterial(player,rcp[1]) < rcp[2] then
				craftFail = 1
				end	
			end
			if craftFail == 0 then
				local inv = player:get_inventory()
					for _,rcp in ipairs(tCraft.recipe) do
					RWeapons_ex.ConsumeMaterial(player,rcp[1],rcp[2])
					end	
						local FinalItem	= tCraft.item
						if tCraft.amount then FinalItem = (tCraft.item.." "..tCraft.amount) end
					local addItem = inv:add_item("main",FinalItem)
					if addItem:get_count()>0 and player:get_pos() then
						core.add_item(player:get_pos(), addItem)
					end

					local ScrollIDX = RWeapons_ex.formsData[name] and RWeapons_ex.formsData[name].CraftScrollIDX or 0
					core.show_formspec(name,"rw_ex_realguns:craft_menu", RWeapons_ex.craftBGform..""..RWeapons_ex.MakeFormOptions(player,ScrollIDX))
			else
				core.chat_send_all("Not enough materials!")
			end
		end
	end
	
end
if formname == "rw_ex_realguns:craft_categories" then
	local CrfName = RWeapons_ex.formsData[name] and RWeapons_ex.formsData[name].CraftsName or "idk"

	if fields["ctgScroll"] and string.find(fields["ctgScroll"],"CHG:") then
	local strNum = string.gsub(fields["ctgScroll"],"CHG:","")
		local name = player:get_player_name()
		core.show_formspec(name,"rw_ex_realguns:craft_categories", RWeapons_ex.CtgForm(CrfName,tonumber(strNum)))
	end
	local ctgID = 0
		for _,ID in pairs(fields) do
			local tn = tonumber(_)
			if tn then ctgID=tn end
		end
		if RWeapons_ex.formsData[name] == nil then
		RWeapons_ex.formsData[name] = {}
		end
		RWeapons_ex.formsData[name].ctg_index = ctgID

	if ctgID~=0 and not fields.quit then
	core.show_formspec(name,"rw_ex_realguns:craft_menu", RWeapons_ex.craftBGform..""..RWeapons_ex.MakeFormOptions(player,0))
	end
end
end)


---
--- on loaded registers
---

core.register_on_mods_loaded(function()

	if rSettings_ArmAnim and core.global_exists("mcl_serverplayer") and mcl_serverplayer.get_visual_wielditem then 
		mcl_serverplayer.get_visual_wielditem = function(player) 
			local Witem = player:get_wielded_item()
			return (core.registered_items[Witem:get_name()] and core.registered_items[Witem:get_name()].RW_anim and ItemStack("") or Witem) 
		end
	end

	for _,item in pairs(core.registered_items) do
		if item.AmmoCaps then
				local override = {}
				local ogGroups = item.groups
				ogGroups["weapon"] = 1
				local AddedDesc = RWeapons_ex.CreateAmmoDescription(item)
			if not item.short_description then override.short_description = item.description end
			override.description = (item.short_description or item.description)..AddedDesc
			override.groups = ogGroups
			core.override_item(_,override)
		end
		if item.groups and item.groups["rw_throwable"] and item.ranged_capabilities then
				local override = {}
				local ogGroups = item.groups
					ogGroups["weapon"] = 1
				local AddedDesc = RWeapons_ex.CreateThrowableDescription(item)
			if not item.short_description then override.short_description = item.description end
			override.description = (item.short_description or item.description)..AddedDesc
			override.groups = ogGroups
			core.override_item(_,override)
		end
		if item.RW_anim then
			core.override_item(_,{on_drop = function(itemstack, dropper, pos)
				local meta = itemstack:get_meta()
					if meta:get_string("wield_image") == "rangedweapons_invis.png" then
					meta:set_string("wield_image","")
					end
					core.item_drop(itemstack, dropper, pos)
				return itemstack
			end})
		end
	end

local groupImgs = {}
for rc,reg_crafts in pairs(RWeapons_ex.crafts_data) do
	for ct,ctg in ipairs(reg_crafts) do
		for cr,crafts in ipairs(ctg.crafts) do
			for m,mats in ipairs(crafts.recipe) do
				if mats[1] and string.find(mats[1], "group:") then
				local mGroup = string.gsub(mats[1],"group:","")
				groupImgs[mGroup] = ""
				end
			end
		end
	end
end
for _,regItem in pairs(core.registered_items) do
	for g,rGroup in pairs(regItem.groups or {}) do
	if groupImgs[g] and groupImgs[g]=="" then groupImgs[g]=_ end
	end
end
for _,gIMG in pairs(groupImgs) do
	RWeapons_ex.matGroups[_] = gIMG
end
end)