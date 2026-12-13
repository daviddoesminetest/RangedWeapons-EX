RWeapons_ex.LastWield = {}
RWeapons_ex.stepPlayers = {}
RWeapons_ex.updateTimer = 0
RWeapons_ex.updateTimerFrac = 0
RWeapons_ex.OtherSteps = {}
RWeapons_ex.RecoilPitch = {}

local rSettings_a_rec = RWeapons_ex.settings.AmmoRecycling
local rSettings_rcl_p = RWeapons_ex.settings.RecoilPitch
local rSettings_gunDur = RWeapons_ex.settings.UseDurability


--RWeapons_ex.OnUnequipped = {function(player,wpnName) core.chat_send_player(player:get_player_name(),"gunUnEquipped "..(wpnName) ) end}
--RWeapons_ex.OnEquipped = {function(player,wpnStack) core.chat_send_player(player:get_player_name(),"gunEquipped "..(wpnStack and wpnStack:get_name() or "") ) end}


local rSettings_gunAmmoDisp = RWeapons_ex.settings.GunAmmoDisp

if rSettings_gunAmmoDisp == false then
	local handleAmmoDisp = function(player,wpnStack)
		local meta = wpnStack:get_meta()
		if meta:get_string("count_meta") ~= "" then
			meta:set_int("count_alignment",0)
			meta:set_string("count_meta","")
			player:set_wielded_item(wpnStack)
		end
	end
	table.insert(RWeapons_ex.OnEquipped,handleAmmoDisp)
end




function RWeapons_ex.MainStep_Bow(player,dtime)
local pName = player:get_player_name()
local wItem = player:get_wielded_item()
local meta = wItem:get_meta()
local controls = player:get_player_control()
if controls.LMB then
	local regItem = core.registered_items[wItem:get_name()]
	local tBowStats = RWeapons_ex.GetRangedCaps(player)
	local currDraw = RWeapons_ex.wpnCharges[pName]
	local maxDraw = tBowStats.chargeTime or 1

if RWeapons_ex.wpnCharges[pName]~=-1 then
	currDraw = currDraw + dtime
	if currDraw>maxDraw then currDraw=maxDraw end
	RWeapons_ex.wpnCharges[pName] = currDraw
	player:set_fov(1/(RWeapons_ex.GetRangedCaps(player).zoom or 1.25),true,maxDraw)
	RWeapons_ex.Recoils[pName] = 100 * (1-(currDraw/maxDraw))
	RWeapons_ex.UpdateWieldWeaponImage(player,wItem,{typeFunc = "charge_bow",drawProg = (currDraw/maxDraw)})
	if regItem.bowType and currDraw >= maxDraw then
		if regItem.bowType=="auto" then
				RWeapons_ex.ShootBow(player,wItem)
				RWeapons_ex.stepPlayers[pName] = nil
			local bCheck = RWeapons_ex.BowCheck(wItem, player)
			if bCheck then
				wItem = bCheck
				player:set_wielded_item(wItem)
			end
		end
		if regItem.bowType=="crossbow" then
			local bCheck = RWeapons_ex.BowCheck(wItem, player)
			if bCheck then
				wItem = bCheck
				wItem:get_meta():set_int("is_loaded",1)
					if meta:get_string("AmmoName") ~= "" then
					RWeapons_ex.ConsumeAmmo(player,meta:get_string("AmmoName"),meta:get_string("AmmoUse"),{})
					RWeapons_ex.SetAnim(player,{name="idle"})
					end
				player:set_wielded_item(wItem)
				RWeapons_ex.SetAnim(player,{name="aim",timerMult = 1.0})
			end
			RWeapons_ex.stepPlayers[pName] = nil
		end
	end
end
RWeapons_ex.AddRecoil(player,0)
else
	if RWeapons_ex.wpnCharges[pName]==-1 then
		RWeapons_ex.wpnCharges[pName] = 0
		RWeapons_ex.stepPlayers[pName] = nil
	end
	local regItem = core.registered_items[wItem:get_name()]
	if regItem.bowType==nil or regItem.bowType=="regular" then
	RWeapons_ex.ShootBow(player,wItem)
	else
	RWeapons_ex.CancelBow(player,wItem)
	end
	RWeapons_ex.stepPlayers[pName] = nil
end


end





function RWeapons_ex.MainStep_yeet(player,dtime)
local pName = player:get_player_name()
local wItem = player:get_wielded_item()
local meta = wItem:get_meta()
local controls = player:get_player_control()
if controls[(RWeapons_ex.currMouseButton[pName] or "LMB")] then
	local regItem = core.registered_items[wItem:get_name()]
	local tYeetStats = RWeapons_ex.GetRangedCaps(player)
	local currDraw = RWeapons_ex.wpnCharges[pName]
	local maxDraw = tYeetStats.chargeTime or 1

if RWeapons_ex.wpnCharges[pName]~=-1 then
	currDraw = currDraw + dtime
	if currDraw>maxDraw then currDraw=maxDraw end
	RWeapons_ex.wpnCharges[pName] = currDraw

	player:set_fov(1/(RWeapons_ex.GetRangedCaps(player).zoom or 1.25),true,maxDraw)
	RWeapons_ex.Recoils[pName] = 100 * (1-(currDraw/maxDraw))
end
RWeapons_ex.AddRecoil(player,0)
else
	if RWeapons_ex.wpnCharges[pName]==-1 then
		RWeapons_ex.wpnCharges[pName] = 0
		RWeapons_ex.stepPlayers[pName] = nil
	end
	RWeapons_ex.yeet(wItem,player)
	RWeapons_ex.wpnCharges[pName] = 0 
	player:set_fov(1,true,0.05)
	RWeapons_ex.AddRecoil(player,-100)
	player:set_wielded_item(wItem)
	RWeapons_ex.stepPlayers[pName] = nil
end
end


function RWeapons_ex.MainStep_Gun(player,dtime)
local pName = player:get_player_name()
local wItem = player:get_wielded_item()
		if rSettings_rcl_p then
		RWeapons_ex.HandleRecoilPitch(player)
		end
	if RWeapons_ex.Recoils[pName]>0 then RWeapons_ex.AddRecoil(player,-(75*dtime)) end
	local controls = player:get_player_control()
	if controls.up or controls.down or controls.left or controls.right then
	if RWeapons_ex.Recoils[pName]<50 then RWeapons_ex.AddRecoil(player,(150*dtime)) end
	end
	if controls.LMB and core.registered_items[wItem:get_name()] and core.registered_items[wItem:get_name()].FullAuto then
		local ShotGun = RWeapons_ex.GunCheck_main(wItem, player, nil)
		player:set_wielded_item(ShotGun)
	end
	if controls.sneak then
		if RWeapons_ex.Recoils[pName]>0 then RWeapons_ex.AddRecoil(player,(-50*dtime)) end
		RWeapons_ex.DefaultOnSneak(player)
		else
		RWeapons_ex.DefaultOnUnSneak(player)
	end
	local meta = wItem:get_meta()
		if meta:get_int("ReloadStage") > 0 and RWeapons_ex.ReloadDelays[pName] and RWeapons_ex.ReloadDelays[pName]<=os.clock() then
			RWeapons_ex.ReloadProgress(wItem, player)
		end
		if meta:get_int("CooldownStage") > 0 and RWeapons_ex.Cooldowns[pName] and RWeapons_ex.Cooldowns[pName]<=os.clock() then
			RWeapons_ex.CooldownProgress(wItem, player)
		end
end



function RWeapons_ex.MainStep_Gun_simple(player,dtime)
local pName = player:get_player_name()
local wItem = player:get_wielded_item()
		if rSettings_rcl_p then
		RWeapons_ex.HandleRecoilPitch(player)
		end
	if RWeapons_ex.Recoils[pName]>0 then RWeapons_ex.AddRecoil(player,-(75*dtime)) end
	local controls = player:get_player_control()
	if controls.up or controls.down or controls.left or controls.right then
	if RWeapons_ex.Recoils[pName]<50 then RWeapons_ex.AddRecoil(player,(150*dtime)) end
	end
	if controls.LMB and core.registered_items[wItem:get_name()] and core.registered_items[wItem:get_name()].FullAuto then
		local ShotGun = RWeapons_ex.GunCheck_simple(wItem, player, nil)
		player:set_wielded_item(ShotGun)
	end
	if controls.sneak then
		if RWeapons_ex.Recoils[pName]>0 then RWeapons_ex.AddRecoil(player,(-50*dtime)) end
		RWeapons_ex.DefaultOnSneak(player)
		else
		RWeapons_ex.DefaultOnUnSneak(player)
	end
	local meta = wItem:get_meta()
		if meta:get_int("ReloadStage") > 0 and RWeapons_ex.ReloadDelays[pName] and RWeapons_ex.ReloadDelays[pName]<=os.clock() then
			RWeapons_ex.ReloadProgress(wItem, player)
		end
		if meta:get_int("CooldownStage") > 0 and RWeapons_ex.Cooldowns[pName] and RWeapons_ex.Cooldowns[pName]<=os.clock() then
			RWeapons_ex.CooldownProgress(wItem, player)
		end
end




function RWeapons_ex.MainStep_Throwable(player,dtime)
local pName = player:get_player_name()
local wItem = player:get_wielded_item()
	if RWeapons_ex.Recoils[pName]>0 then RWeapons_ex.AddRecoil(player,-(75*dtime)) end
	local controls = player:get_player_control()
	if controls.up or controls.down or controls.left or controls.right then
	if RWeapons_ex.Recoils[pName]<50 then RWeapons_ex.AddRecoil(player,(150*dtime)) end
	end
	if controls.sneak then
		if RWeapons_ex.Recoils[pName]>0 then RWeapons_ex.AddRecoil(player,(-50*dtime)) end
		RWeapons_ex.DefaultOnSneak(player)
		else
		RWeapons_ex.DefaultOnUnSneak(player)
	end
end


function RWeapons_ex.FracSecUpdate(player)
	---- collect projectile residue
	local gPos = player:get_pos()
	if gPos then
	gPos.y = gPos.y + (RWeapons_ex.settings.ResidueCollectRange*0.75)
	for clc in core.objects_inside_radius(gPos, RWeapons_ex.settings.ResidueCollectRange) do 
		local itmEnt = clc:get_luaentity() 
		if itmEnt and itmEnt.name~="rangedweapons_ex_api:projectile" then
			if itmEnt.ItemString or itmEnt.leftRes then
				local inv = player:get_inventory()
				inv:add_item("main",itmEnt.ItemString or itmEnt.leftRes)
				clc:remove()
			elseif itmEnt.leftShell and clc:get_properties().physical == true then
				local inv = player:get_inventory()
				inv:add_item("main",itmEnt.leftShell)
				clc:remove()
			end
		end
	end
	end
	----------
end


function RWeapons_ex.SecUpdate(player)
	local wItem = player:get_wielded_item()
	local meta = wItem:get_meta()
	if meta:get_string("AmmoName") ~= "" then RWeapons_ex.UpdateAmmoRes(player,RWeapons_ex.CountItem(player,meta:get_string("AmmoName")),meta:get_string("AmmoName")) 
	else
		local regGun = core.registered_items[wItem:get_name()] 
		if regGun and regGun.ammo then
			local bAmmo = {}
			if regGun.NoLoadedAmmo then
				bAmmo = RWeapons_ex.GetFirstAmmo(player,regGun.ammo,1)
			else
				bAmmo = RWeapons_ex.FindBestAmmo(RWeapons_ex.GetSuitableAmmo(player,regGun.ammo))
			end
			local bAmmoCount = RWeapons_ex.CountItem(player,bAmmo.name)
			if regGun.ammo[""] and meta:get_string("AmmoName")=="" and bAmmoCount==0 then
			RWeapons_ex.UpdateAmmoRes(player,"--","") 
			else
			RWeapons_ex.UpdateAmmoRes(player,RWeapons_ex.CountItem(player,bAmmo.name),bAmmo.name) 
			end
		end
	end
end


function RWeapons_ex.HandleRecoilPitch(player)
local pName = player:get_player_name()
if RWeapons_ex.RecoilPitch[pName] and (RWeapons_ex.RecoilPitch[pName].goal ~= 0 or RWeapons_ex.RecoilPitch[pName].curr ~= 0) then
	player:set_look_vertical(player:get_look_vertical() + math.rad(RWeapons_ex.RecoilPitch[pName].curr))
	RWeapons_ex.RecoilPitch[pName].curr = (RWeapons_ex.RecoilPitch[pName].goal + (RWeapons_ex.RecoilPitch[pName].curr*2))/3
	if RWeapons_ex.RecoilPitch[pName].goal*0.9 < RWeapons_ex.RecoilPitch[pName].curr then
		RWeapons_ex.RecoilPitch[pName].goal = 0
	end
	if RWeapons_ex.RecoilPitch[pName].goal==0 and RWeapons_ex.RecoilPitch[pName].curr>-0.1 then
		RWeapons_ex.RecoilPitch[pName].curr = 0
	end
end 
end

RWeapons_ex.EnchantApply = {
	["ammo_save"] = {{statName = "AmmoSave",ApplyFunc = function(stat,value) return (stat or 0) + (value * ((100-(stat or 0))/100)) end}},
	["firepower"] = {{statName = "damage",ApplyFunc = function(stat,value)
		stat.fleshy = ((stat.fleshy or 0) * (1+(value*0.1))) + value
		return stat
	end}},
	["pushing"] = {{statName = "damage",ApplyFunc = function(stat,value)
		stat.knockback = ((stat.knockback or 0) * (1+(value*0.25))) + (value*2)
		return stat
	end}},
	["skeletonized"] = {{statName = "mobility",ApplyFunc = function(stat,value)return ((stat or 100) + ((value*15) * ((100-(stat or 100))/100))) + value*5 end}},
	["steady"] = {{statName = "recoil",ApplyFunc = function(stat,value)return (stat or 0)*value end}},
	["unbreaking"] = {{statName = "unbreaking",ApplyFunc = function(stat,value)return (stat or 0)+(value) end}},
	["piercing"] = {{statName = "pen_mult_mob",ApplyFunc = function(stat,value)return (stat or 1.0)*(value) end}},
	["armor_breach"] = {{statName = "armor_pen",ApplyFunc = function(stat,value)
		if stat == nil then stat = {} end
		stat.fleshy = (stat.fleshy or 0) + (value * ((100-(stat.fleshy or 0))/100))
		return stat
	end}},
	["multishot"] = {
		{statName = "projMult",ApplyFunc = function(stat,value)return (stat or 1)+value end},
		{statName = "accuracy",ApplyFunc = function(stat,value)return (stat or 100)*(9/(9+value)) end},
	},
	["quickcharge"] = {{statName = "chargeTime",ApplyFunc = function(stat,value)return (stat or 1.0)*value end}},
	["executioner"] = {
		{statName = "crit",ApplyFunc = function(stat,value)return (stat or 0)+(value*2) end},
		{statName = "critMult",ApplyFunc = function(stat,value)return (stat or 0) + (value*0.5) end}
	},
}


function RWeapons_ex.RefreshWeapon(player)
	local wItem = player:get_wielded_item()
	local wpnName = wItem:get_name()
	local pName = player:get_player_name()
	if core.registered_items[wpnName] and core.registered_items[wpnName].ranged_capabilities then
		RWeapons_ex.LastWield[pName].stats = table.copy_with_metatables(core.registered_items[wpnName].ranged_capabilities)
		RWeapons_ex.UpdateAccMult(player,wItem)
		RWeapons_ex.CheckOnEquipWeapon(player,wItem)
	end
end


function RWeapons_ex.gStep(player,dtime)

	local pName = player:get_player_name()
	local wItem = player:get_wielded_item()
	local wpnName = wItem:get_name()
	local meta = wItem:get_meta()
	local wIdx = player:get_wield_index()
	if RWeapons_ex.LastWield[pName] ~= nil or core.registered_items[wpnName] and core.registered_items[wpnName].ranged_capabilities then
---- weapon changed
if RWeapons_ex.LastWield[pName]==nil or player:get_wielded_item():get_name() ~= RWeapons_ex.LastWield[pName].item or wIdx~=RWeapons_ex.LastWield[pName].index then
if RWeapons_ex.LastWield[pName] then 
	local oldItem = RWeapons_ex.LastWield[pName].item
	RWeapons_ex.LastWield[pName] = nil 
	RWeapons_ex.CheckOnUnequipWeapon(player,oldItem)
end
	if core.registered_items[wpnName] and core.registered_items[wpnName].ranged_capabilities then
		RWeapons_ex.LastWield[pName] = {index = wIdx,item = wItem:get_name(),stats = table.copy_with_metatables(core.registered_items[wpnName].ranged_capabilities) }
		RWeapons_ex.UpdateAccMult(player,wItem)
		RWeapons_ex.CheckOnEquipWeapon(player,wItem)
		--core.chat_send_all(RWeapons_ex.LastWield[pName].item.." w item")
	end
end
----
---- do step stuff if player is using a gun or something else that needs it.
if RWeapons_ex.stepPlayers[pName] then
	RWeapons_ex.stepPlayers[pName](player,dtime)
end
-----
	end

if RWeapons_ex.OtherSteps[pName] then
for s,oStep in pairs(RWeapons_ex.OtherSteps[pName]) do
	oStep(player,dtime)
end end

end

core.register_globalstep(function(dtime)
	RWeapons_ex.updateTimer = RWeapons_ex.updateTimer + dtime
	if RWeapons_ex.updateTimer>=1 then
		RWeapons_ex.updateTimer = 0
		for _, player in ipairs(core.get_connected_players()) do
		RWeapons_ex.SecUpdate(player)
		end
	end
	RWeapons_ex.updateTimerFrac = RWeapons_ex.updateTimerFrac + dtime
	if RWeapons_ex.updateTimerFrac>=0.2 then
		RWeapons_ex.updateTimerFrac = 0
		for _, player in ipairs(core.get_connected_players()) do
		RWeapons_ex.FracSecUpdate(player)
		end
	end

for _, player in ipairs(core.get_connected_players()) do
RWeapons_ex.gStep(player,dtime)
end end)


function RWeapons_ex.AddPlayerStep(player,stepName,stepFunc)
	local pName = player:get_player_name()
	if RWeapons_ex.OtherSteps[pName]==nil then RWeapons_ex.OtherSteps[pName]={} end
	RWeapons_ex.OtherSteps[pName][stepName] = stepFunc
end
function RWeapons_ex.RemovePlayerStep(player,stepName)
	local pName = player:get_player_name()
	if RWeapons_ex.OtherSteps[pName] and RWeapons_ex.OtherSteps[pName][stepName] then RWeapons_ex.OtherSteps[pName][stepName]=nil end
end