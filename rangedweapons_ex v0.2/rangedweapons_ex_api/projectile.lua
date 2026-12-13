
local rSettings_a_rec = RWeapons_ex.settings.AmmoRecycling
local rSettings_hitmarker = RWeapons_ex.settings.hitmarker


--------------------------------
----- projectile functions -----
--------------------------------

--- Force visual and velocity change

function RWeapons_ex.DoProjectileForce(proj,dtime)

local vel = proj.object:get_velocity()
local rot = proj.object:get_rotation()
local projForce = proj.force or 100
local InitVel = proj.InitVelocity or vel
local InitSize = proj.InitVelocity or vel

if proj.life_timer and proj.life_timer>0.05 and dtime<1 and proj.hasHit==0 then
	if projForce<100 and not proj.cantFall then
	proj.fall = proj.fall + ( ((dtime* (1-(projForce/100)) )*10) * (proj.fallMult or 1) )
	end
	proj.object:set_velocity({x=InitVel.x*(projForce/100),y=(InitVel.y*(projForce/100))-proj.fall,z=InitVel.z*(projForce/100)})
	if proj.force>0 then proj.force = projForce-( ( (proj.forceLoss or 20)  *(projForce/100)) *dtime) else proj.force=0 end
end

local vel = proj.object:get_velocity()
local pitch = math.atan2(vel.y,math.sqrt(vel.x^2+vel.z^2))

if proj.VelSize then
local InitSize = proj.InitSize or {x=0.75,y=0.75,z=0.025}
	if proj.stretchTime == nil then proj.stretchTime = 0 end
	if proj.stretchTime < os.clock() then
		proj.stretchTime = os.clock() + 0.2
		proj.object:set_properties({visual_size={x=InitSize.x+((math.abs(vel.x)+math.abs(vel.y)+math.abs(vel.z))/35), y=InitSize.y, z=InitSize.z}})
	end
end

if proj.RotDir then 
	local rDir = proj.RotDir
	local ogRot = proj.object:get_rotation()
	local fnlRot = {x = rDir.x*(projForce/100),y = rDir.y*(projForce/100),z = rDir.z*(projForce/100)}
	proj.object:set_rotation({x=ogRot.x+math.rad(fnlRot.x),y=ogRot.y+math.rad(fnlRot.y),z=ogRot.z+math.rad(fnlRot.z)})
else
	proj.object:set_rotation({x=rot.x,y=rot.y,z=pitch})
end

end
----

function RWeapons_ex.ProjSpawnResidue(self,SPpos)
	if self.IsRcProj or (self.object and self.object:is_valid()) then
		local residue = core.add_entity(SPpos,"rangedweapons_ex_api:proj_residue")
		local rot = self.object and self.object:get_rotation() or vector.dir_to_rotation(vector.rotate_around_axis(vector.direction(self.StartPos, self.EndPos), {x=0,y=1,z=0}, math.rad(-90)))
		residue:set_rotation(rot)
		if self.ResProps then
			residue:set_properties(self.ResProps)
		end
		if self.ItemSTR and residue:get_luaentity() then residue:get_luaentity().ItemString = self.ItemSTR end
		if self.object then self.object:remove() end
		return residue
	end
end


function RWeapons_ex.ProjForceLoss(proj,amount,misc)
	local lossMult = 1.0
	if misc.IsMult then
	proj.force = (proj.force*(1-amount))*lossMult
	else
	proj.force = proj.force-(amount*lossMult)
	end

	if proj.forceSurvive then 
		if proj.force < 1 then
		proj.force = 1
		end
	else
		if proj.force < 0 then
		proj.force = 0 
		end
	if proj.force<1 and proj.hasHit == 0 then
		proj.object:set_pos(proj.lastpos) 
		proj.object:set_velocity({x=0,y=0,z=0}) 
		proj.object:set_acceleration({x=0,y=0,z=0}) 
		proj.hasHit=1
			if proj.forceDepFunc then
			proj.forceDepFunc(misc.reason or {type = "none"},proj)
			end
	end
	end
end

function RWeapons_ex.ProjForceLossRC(proj,amount,misc)
	local lossMult = 1.0
	if misc.IsMult then
	proj.force = (proj.force*(1-amount))*lossMult
	else
	proj.force = proj.force-(amount*lossMult)
	end
		if proj.force < 0 then
		proj.force = 0 
		end
	if proj.force<1 and proj.hasHit == 0 then
		proj.hasHit=1
			if proj.forceDepFunc then
			proj.forceDepFunc(misc.reason or {type = "none"},proj)
			end
	end
end


function RWeapons_ex.ProjInsideWater(self)
	if self.fall then
		self.fall = self.fall * 0.9
	end
end


function RWeapons_ex.DoRicochet(self,backPos)
			if self.object:get_properties().physical == false then
				if self.life_timer<0.05 then
				self.object:set_properties({physical=true}) 
				end

			local objVel = self.object:get_velocity()
			if backPos.y>0.5 or backPos.y<-0.5 then
				if backPos.y > 0 then
					self.fall = (objVel.y*0.5) +(5 * (self.force/100))			
					else
					self.fall = (objVel.y*0.5) -(5 * (self.force/100))	
				end
			self.lastBounce = os.clock()+0.2
				if self.force < 20 then 
					self.object:set_properties({physical=true}) 
				end
			end

			if (backPos.y < 0.5 and backPos.y > -0.5) and (self.lastBounce==nil or self.lastBounce < os.clock()) then
			if math.abs(backPos.x)>math.abs(backPos.z) then
			if backPos.x < 0 then
				self.InitVelocity.x = self.InitVelocity.x * math.floor(backPos.x)
				else
				self.InitVelocity.x = self.InitVelocity.x * math.ceil(-backPos.x)
			end end
			if math.abs(backPos.z)>math.abs(backPos.x) then
			if backPos.z < 0 then
				self.InitVelocity.z = self.InitVelocity.z * math.floor(backPos.z)
				else
				self.InitVelocity.z = self.InitVelocity.z * math.ceil(-backPos.z)
			end
			end
			self.lastBounce = os.clock()+0.05
			end

			end
end


function RWeapons_ex.ProjectileBlockHitRC(rc_proj,pos,alt_pos,int_pos)
	local self = rc_proj.fakeEnt
	local tNode = core.get_node(pos)
	local PProps = self.ProjProps or {}
	if tNode and (self.IgnoredNodes==nil or self.IgnoredNodes[tNode.name]==nil) then
		local lostForce = {amount = 0,IsMult = false}

		local hDist = vector.distance(self.StartPos, pos)
		local eDist = vector.distance(self.StartPos, self.EndPos)	
		if eDist==0 then eDist=1 end
		local lDist = vector.distance(self.lastpos, pos)
		local dfLoss = ((self.forceLoss) * (lDist/eDist) )

		--core.chat_send_all("fLoss "..dfLoss)
		self.force = self.force-dfLoss
		if self.force < 1 then self.force = 1 end
		self.lastpos = pos


		if core.registered_nodes[tNode.name] then
		local nodeDef = core.registered_nodes[tNode.name]
			if nodeDef.walkable and nodeDef.walkable==true then lostForce.amount=100 end
			local nCol = self.ColNodes and self.ColNodes[tNode.name] or RWeapons_ex.ColNodes[tNode.name]
		-----	
		if nCol then 
			lostForce = {amount = nCol.pen_resistance or 100,IsMult = nCol.res_IsMult or false}
			if nCol.OnProjInside then nCol.OnProjInside(pos,rc_proj) end
		else
		if nodeDef.groups then 
			local ndGroups = nodeDef.groups
			local globCol = self.ColNodeGroups or RWeapons_ex.ColNodeGroups
			for _,nGroup in pairs(nodeDef.groups) do
			if globCol[_] then 
				lostForce = {amount = globCol[_].pen_resistance[nGroup] or globCol[_].pen_resistance["default"] or 100,IsMult = globCol[_].res_IsMult or false }
				if globCol[_].OnProjInside then globCol[_].OnProjInside(pos,rc_proj) end
			end end 
		end end
		------
			if PProps.node_pen and PProps.node_pen > 0 then
				lostForce.amount = (lostForce.amount/PProps.node_pen)
			else
				lostForce.amount = 100
			end
		RWeapons_ex.ProjForceLossRC(self,lostForce.amount,{reason={type="node",name=tNode.name,pos=pos},IsMult = lostForce.IsMult})
		---
		if self.OnNodeCol then self.OnNodeCol(pos,self) end 
		if nodeDef.OnProjectileHit then nodeDef.OnProjectileHit(pos,self) end 
		if self.LastNodeName ~= tNode.name then
			if self.LastNodeName~="" then
				--core.chat_send_all("Bullet Exited:".. self.LastNodeName )
				local LnodeDef = core.registered_nodes[self.LastNodeName]
				local LndGroups = LnodeDef.groups
					if LndGroups["water"] and self.StepFuncs and self.StepFuncs["InLiquid"] then
					self.StepFuncs["InLiquid"] = nil 
					end
			if nodeDef.OnProjectileExit then nodeDef.OnProjectileExit(pos,self) end 
			end
				RWeapons_ex.SpawnBlockColParticles(int_pos,tNode.name)
				self.LastNodeName = tNode.name 
		if nodeDef.sounds and nodeDef.sounds.dug and nodeDef.sounds.dug.name then
		core.sound_play(nodeDef.sounds.dug.name, {
			pos = int_pos, 
			gain = 1.0, 
			pitch = 0.9 + (math.random(0,20)/100),
			max_hear_distance = 32,
		}, true) 
		end
			if self.force and self.force > 0 then
			--core.chat_send_all("Bullet Entered:".. self.LastNodeName )
			if nodeDef.OnProjectileEnter then nodeDef.OnProjectileEnter(pos,self) end 
			end
		end

		---------------
		if self.LastNodeName~="" and self.force and self.force>1 then

		local backPos = {
			x = (pos.x-alt_pos.x),
			y = (pos.y-alt_pos.y),
			z = (pos.z-alt_pos.z),
		}
		local behindPos = {
			x = pos.x + (pos.x-alt_pos.x),
			y = pos.y + (pos.y-alt_pos.y),
			z = pos.z + (pos.z-alt_pos.z),
			} 
			local bNode = core.get_node(behindPos)
			if bNode.name == "air" then
				--core.chat_send_all("Bullet Exited:".. self.LastNodeName .."x"..(pos.x-alt_pos.x).."y"..(pos.y-alt_pos.y).."z"..(pos.z-alt_pos.z).." "..bNode.name )
				RWeapons_ex.SpawnBlockColParticles(behindPos,self.LastNodeName)
			end
		end
			if self.force and self.force<=1 then
				if self.leftRes and rSettings_a_rec >= (self.resLevel or 2) then
				local projRes = RWeapons_ex.ProjSpawnResidue(self,int_pos)
					if projRes and projRes:is_valid() then projRes:get_luaentity().StuckBlockPos = pos end
				if self.leftRes and projRes and projRes:is_valid() and rSettings_a_rec >= (self.resLevel or 2)  then
					local luaEnt = projRes:get_luaentity()
					luaEnt.MaxLifeTime = RWeapons_ex.settings.ResidueLifeTime[2]
					luaEnt.leftRes = self.leftRes
				end
				else
					if self.AmmoItem then
					RWeapons_ex.SpawnProjBreakParticles(alt_pos,self.AmmoItem)
					end
				end
			end
		core.check_for_falling(pos)
		--------------

		---
		end

	end
	return rc_proj
end


function RWeapons_ex.ProjectileBlockHit(self,pos,alt_pos,int_pos)

	local toRicochet = self.ricochet and true or false
	local rico = {}
		if toRicochet == true then
		rico = self.ricochet 
		end
	local tNode = core.get_node(pos)
	local PProps = self.ProjProps or {}

	if tNode and pos ~= self.LastNode and (self.IgnoredNodes==nil or self.IgnoredNodes[tNode.name]==nil) then
		local lostForce = {amount = 0,IsMult = false}
		self.LastNode = pos
		if core.registered_nodes[tNode.name] then
		local nodeDef = core.registered_nodes[tNode.name]

			if nodeDef.walkable and nodeDef.walkable==true then lostForce.amount=100 end
			local nCol = self.ColNodes and self.ColNodes[tNode.name] or RWeapons_ex.ColNodes[tNode.name]
		-----	
		if nCol then 
			lostForce = {amount = nCol.pen_resistance or 100,IsMult = nCol.res_IsMult or false}
			if nCol.OnProjInside then nCol.OnProjInside(pos,self.object) end
			if rico.excludedNodes and rico.excludedNodes[tNode.name] then toRicochet = false end
		else
		if nodeDef.groups then 
			local ndGroups = nodeDef.groups


			local globCol = self.ColNodeGroups or RWeapons_ex.ColNodeGroups
			for _,nGroup in pairs(nodeDef.groups) do
			if globCol[_] then 
				lostForce = {amount = globCol[_].pen_resistance[nGroup] or globCol[_].pen_resistance["default"] or 100,IsMult = globCol[_].res_IsMult or false }
				if ndGroups["water"] then
					if self.StepFuncs == nil then self.StepFuncs={} end
					self.StepFuncs["InLiquid"] = RWeapons_ex.ProjInsideWater
				end
				if globCol[_].OnProjInside then globCol[_].OnProjInside(pos,self.object) end
				if toRicochet == true then
					if rico.excludedGroups and rico.excludedGroups[_] then toRicochet = false end
				end
			end end 
		end end
		------
			if PProps.node_pen and PProps.node_pen > 0 then
				if toRicochet == true and rico.forceLoss then
					lostForce.amount = rico.forceLoss
					lostForce.IsMult = true
				else
				lostForce.amount = (lostForce.amount/PProps.node_pen)
				end
			else
				lostForce.amount = 100
			end
			RWeapons_ex.ProjForceLoss(self,lostForce.amount,{reason={type="node",name=tNode.name,pos=pos},IsMult = lostForce.IsMult})

		--------

		if self.OnNodeCol then self.OnNodeCol(pos,self) end 
		if nodeDef.OnProjectileHit then nodeDef.OnProjectileHit(pos,self) end 
		if self.LastNodeName ~= tNode.name then
			if self.LastNodeName~="" then
				--core.chat_send_all("Bullet Exited:".. self.LastNodeName )
				local LnodeDef = core.registered_nodes[self.LastNodeName]
				local LndGroups = LnodeDef.groups
					if LndGroups["water"] and self.StepFuncs and self.StepFuncs["InLiquid"] then
					self.StepFuncs["InLiquid"] = nil 
					end
			if nodeDef.OnProjectileExit then nodeDef.OnProjectileExit(pos,self) end 
			end
				RWeapons_ex.SpawnBlockColParticles(alt_pos,tNode.name)
				self.LastNodeName = tNode.name 
		if nodeDef.sounds and nodeDef.sounds.dug and nodeDef.sounds.dug.name then
		core.sound_play(nodeDef.sounds.dug.name, {
			object = self.object, 
			gain = 1.0, 
			pitch = 0.9 + (math.random(0,20)/100),
			max_hear_distance = 32,
		}, true) 
		end
			if self.force and self.force > 0 then
			--core.chat_send_all("Bullet Entered:".. self.LastNodeName )
			if nodeDef.OnProjectileEnter then nodeDef.OnProjectileEnter(pos,self) end 
			end
		end

		if self.LastNodeName~="" and self.force and self.force>1 then


		local backPos = {
			x = (pos.x-alt_pos.x),
			y = (pos.y-alt_pos.y),
			z = (pos.z-alt_pos.z),
		}
		local behindPos = {
			x = pos.x + (pos.x-alt_pos.x),
			y = pos.y + (pos.y-alt_pos.y),
			z = pos.z + (pos.z-alt_pos.z),
			} 
			local bNode = core.get_node(behindPos)
			if bNode.name == "air" then
				--core.chat_send_all("Bullet Exited:".. self.LastNodeName .."x"..(pos.x-alt_pos.x).."y"..(pos.y-alt_pos.y).."z"..(pos.z-alt_pos.z).." "..bNode.name )
				RWeapons_ex.SpawnBlockColParticles(behindPos,self.LastNodeName)
			end

			if toRicochet==true and self.object:is_valid()  then
			RWeapons_ex.DoRicochet(self,backPos)
			end
		
		end
		

			if self.force and self.force<=1 and not self.forceSurvive then

				if self.leftRes and rSettings_a_rec >= (self.resLevel or 2) then
				local projRes = RWeapons_ex.ProjSpawnResidue(self,int_pos)
					if projRes and projRes:is_valid() then projRes:get_luaentity().StuckBlockPos = pos end
				if self.leftRes and projRes and projRes:is_valid() and rSettings_a_rec >= (self.resLevel or 2)  then
					local luaEnt = projRes:get_luaentity()
					luaEnt.MaxLifeTime = RWeapons_ex.settings.ResidueLifeTime[2]
					luaEnt.leftRes = self.leftRes
				end
				else
					if self.AmmoItem then
					RWeapons_ex.SpawnProjBreakParticles(alt_pos,self.AmmoItem)
					end
					self.object:remove()
				end
			end
		end
		core.check_for_falling(pos)
	end

end


RWeapons_ex.OtherDefenseFunc = function(obj,reduction)
	return 0
end
RWeapons_ex.OtherDefenseFuncReset = function(obj,setDef)
end

if core.global_exists("eqp_accessories") then
	RWeapons_ex.OtherDefenseFunc = function(obj,reduction)
		local OGdef = 0
		if obj and obj:is_player() then
			local pName = obj:get_player_name()
			if eqp_accessories.PlayerStats[pName] and eqp_accessories.PlayerStats[pName]["defense"] then
				local pStats = eqp_accessories.PlayerStats[pName]
				OGdef = pStats["defense"]
				pStats["defense"] = pStats["defense"] * (1 - (reduction/100))
			end
		end
		return OGdef
	end
	RWeapons_ex.OtherDefenseFuncReset = function(obj,setDef)
		if obj and obj:is_player() then
		local pName = obj:get_player_name()
			if eqp_accessories.PlayerStats[pName] and eqp_accessories.PlayerStats[pName]["defense"] then
			eqp_accessories.PlayerStats[pName]["defense"] = setDef
			end
		end
	end
end

function RWeapons_ex.ProjectileEntHitRC(rc_proj,obj,pos,alt_pos,int_pos)
	local self = rc_proj.fakeEnt
	local luaMob = obj:get_luaentity()
	local PProps = self.ProjProps or {}
	local lostForce = {amount = 100,IsMult = false}
	local globCol = {}
			if luaMob and RWeapons_ex.ColMobs[luaMob.name] then globCol = RWeapons_ex.ColMobs[luaMob.name] end
			if PProps.mob_pen and PProps.mob_pen > 0 then
			lostForce = {amount = (globCol.pen_resistance or 100) / PProps.mob_pen,IsMult = globCol.res_IsMult or false}
			end

		local hDist = vector.distance(self.StartPos, pos)
		local eDist = vector.distance(self.StartPos, self.EndPos)	
		if eDist==0 then eDist=1 end
		local lDist = vector.distance(self.lastpos, pos)
		local dfLoss = ((self.forceLoss) * (lDist/eDist) )

		--core.chat_send_all("fLoss "..dfLoss)
		self.force = self.force-dfLoss
		if self.force < 1 then self.force = 1 end
		self.lastpos = pos

if not self.NoDamage then
	local hmImg = "rangedweapons_hitmarker.png"
	local isCrit = false
	if globCol.type and PProps.dmgMobTypes and PProps.dmgMobTypes[globCol.type] then
		local dmgChange = PProps.dmgMobTypes[globCol.type]
		if dmgChange.mult then 
			for _,dch in pairs(dmgChange.mult) do
			PProps.damage[_] = (PProps.damage[_] or 0) * dch
			end
		hmImg = "rangedweapons_hitmarker_dmgchange.png"
		end
	end


	if PProps.crit and math.random(1,10000) <= (PProps.crit*100) then
		isCrit = true
		hmImg = "rangedweapons_hitmarker_crit.png"
	end




	local final_damage = {}

	if PProps.DPS_gain then
		local dMult = (hDist/eDist)
		--core.chat_send_all("distMult:"..dMult)

		for _,dps in pairs(PProps.DPS_gain) do
		PProps.damage[_] = (PProps.damage[_] or 0) + (dps*dMult)
		end
	end
	if PProps.damage then
		for _,dmg in pairs(PProps.damage) do
		final_damage[_] = dmg * (0.2 + ((self.force or 100)/125))
			if isCrit==true then
			final_damage[_] = final_damage[_]*(PProps.critMult or 2.0)
			end
		end
	end
		if final_damage.knockback then final_damage.knockback = final_damage.knockback * RWeapons_ex.KBmult end
		final_damage.ranged = 1
		local ogDef = nil
		local ogArmor = obj:get_armor_groups()
		local newArmor = {}
		if PProps.armor_pen then
			--core.chat_send_all(core.serialize(PProps.armor_pen))
			local AP = PProps.armor_pen
			for _,ag in pairs(ogArmor) do
				newArmor[_] = ag
				if AP[_] then
				newArmor[_] = (newArmor[_] + (AP[_]*((100-newArmor[_])*0.01)) )
				if newArmor[_]<0 then newArmor[_]=0 end
				end
			end	
			obj:set_armor_groups(newArmor)
				if PProps.armor_pen.fleshy then
				ogDef = RWeapons_ex.OtherDefenseFunc(obj,PProps.armor_pen.fleshy)
				end
		end
		--core.chat_send_all(core.serialize(final_damage))
		obj:punch(self.owner or nil, 1.0, {full_punch_interval = 1.0,damage_groups = final_damage }, nil)
		obj:set_armor_groups(ogArmor)
		if ogDef then RWeapons_ex.OtherDefenseFuncReset(obj,ogDef) end
			if rSettings_hitmarker then
			RWeapons_ex.AddHitMarker(self.owner,{image = hmImg})
			end
end

		if self.OnEntCol then self.OnEntCol(pos,self,obj) end 


	RWeapons_ex.ProjForceLossRC(self,lostForce.amount,{reason={type="mob",mob=obj},IsMult = lostForce.IsMult})
	if self.force and self.force<=1 and not self.forceSurvive then
			if self.leftRes and rSettings_a_rec >= (self.resLevel or 2) then
			local projRes = RWeapons_ex.ProjSpawnResidue(self,int_pos)
			if projRes and projRes:is_valid() then
				local luaEnt = projRes:get_luaentity()
				luaEnt.MaxLifeTime = RWeapons_ex.settings.ResidueLifeTime[2]
				luaEnt.leftRes = self.leftRes
				end
			else
				if self.AmmoItem then
				RWeapons_ex.SpawnProjBreakParticles(alt_pos,self.AmmoItem)
				end
			end
		end
end


function RWeapons_ex.ProjectileEntHit(self,obj,pos,alt_pos,int_pos)

	local toRicochet = self.ricochet and true or false
	local rico = {}
		if toRicochet == true then
		rico = self.ricochet 
		end
	local luaMob = obj:get_luaentity()
	local PProps = self.ProjProps or {}
	local lostForce = {amount = 100,IsMult = false}
	local globCol = {}
			if luaMob and RWeapons_ex.ColMobs[luaMob.name] then globCol = RWeapons_ex.ColMobs[luaMob.name] end
			if PProps.mob_pen and PProps.mob_pen > 0 then
			lostForce = {amount = (globCol.pen_resistance or 100) / PProps.mob_pen,IsMult = globCol.res_IsMult or false}
			end
if not self.NoDamage then
	local hmImg = "rangedweapons_hitmarker.png"
	local isCrit = false
	if globCol.type and PProps.dmgMobTypes and PProps.dmgMobTypes[globCol.type] then
		local dmgChange = PProps.dmgMobTypes[globCol.type]
		if dmgChange.mult then 
			for _,dch in pairs(dmgChange.mult) do
			PProps.damage[_] = (PProps.damage[_] or 0) * dch
			end
		hmImg = "rangedweapons_hitmarker_dmgchange.png"
		end
	end


	if PProps.crit and math.random(1,10000) <= (PProps.crit*100) then
		isCrit = true
		hmImg = "rangedweapons_hitmarker_crit.png"
	end


	local final_damage = {}
	if PProps.DPS_gain and self.timeFired then
		for _,dps in pairs(PProps.DPS_gain) do
		PProps.damage[_] = (PProps.damage[_] or 0) + (dps*(os.clock()-self.timeFired))
		end
	end
	if PProps.damage then
		for _,dmg in pairs(PProps.damage) do
		final_damage[_] = dmg * (0.2 + ((self.force or 100)/125))
			if isCrit==true then
			final_damage[_] = final_damage[_]*(PProps.critMult or 2.0)
			end
		end
	end
		if final_damage.knockback then final_damage.knockback = final_damage.knockback * RWeapons_ex.KBmult end
		final_damage.ranged = 1
		local ogDef = nil
		local ogArmor = obj:get_armor_groups()
		local newArmor = {}
		if PProps.armor_pen then
			--core.chat_send_all(core.serialize(PProps.armor_pen))
			local AP = PProps.armor_pen
			for _,ag in pairs(ogArmor) do
				newArmor[_] = ag
				if AP[_] then
				newArmor[_] = (newArmor[_] + (AP[_]*((100-newArmor[_])*0.01)) )
				if newArmor[_]<0 then newArmor[_]=0 end
				end
			end	
			obj:set_armor_groups(newArmor)
				if PProps.armor_pen.fleshy then
				ogDef = RWeapons_ex.OtherDefenseFunc(obj,PProps.armor_pen.fleshy)
				end
		end
		--core.chat_send_all(core.serialize(final_damage))
		obj:punch(self.owner or self, 1.0, {full_punch_interval = 1.0,damage_groups = final_damage }, nil)
		obj:set_armor_groups(ogArmor)
		if ogDef then RWeapons_ex.OtherDefenseFuncReset(obj,ogDef) end
			if rSettings_hitmarker then
			RWeapons_ex.AddHitMarker(self.owner,{image = hmImg})
			end
end

		if self.OnEntCol then self.OnEntCol(pos,self,obj) end 

				if toRicochet == true and rico.mobForceLoss then
					lostForce.amount = rico.mobForceLoss
					lostForce.IsMult = true
				end

	RWeapons_ex.ProjForceLoss(self,lostForce.amount,{reason={type="mob",mob=obj},IsMult = lostForce.IsMult})
	if self.force and self.force<=1 and not self.forceSurvive then
			if self.leftRes and rSettings_a_rec >= (self.resLevel or 2) then
			local projRes = RWeapons_ex.ProjSpawnResidue(self,int_pos)
			if projRes and projRes:is_valid() then
				local luaEnt = projRes:get_luaentity()
				luaEnt.MaxLifeTime = RWeapons_ex.settings.ResidueLifeTime[2]
				luaEnt.leftRes = self.leftRes
				end
			else
				if self.AmmoItem then
				RWeapons_ex.SpawnProjBreakParticles(alt_pos,self.AmmoItem)
				end
				self.object:remove()
			end
		end
		local backPos = {
			x = (pos.x-alt_pos.x),
			y = (pos.y-alt_pos.y),
			z = (pos.z-alt_pos.z),
		}
		if toRicochet==true and self.object:is_valid()  then
		RWeapons_ex.DoRicochet(self,backPos)
		end
end
-------------
-------------
-------------


local RW_EX_projectile = {
	life_timer = 0,
	hasHit = 0,
	LastNode = {},
	LastNodeName = "",
initial_properties = {
	physical = false,
	hp_max = 420,
	glow = 1,
	visual = "sprite",
	pointable = false,
	visual_size = {x=0.75, y=0.75, z= 0.75},
	automatic_face_movement_dir = 180.0,
    	automatic_face_movement_max_rotation_per_sec = 720,
	textures = {"rangedweapons_buckshotball.png"},
        --collide_with_objects = true,
	collisionbox = {-0.0025, -0.0025, -0.0025, 0.0025, 0.0025, 0.0025},
	static_save = false,
},
}

RW_EX_projectile.on_step = function(self, dtime, moveresult)
self.life_timer = self.life_timer + dtime

local obj = self.object
local pos = obj:get_pos()
local lPos = self.lastpos
local PProps = self.ProjProps


if obj and self.owner and PProps and self.hasHit == 0 then
	if lPos and self.StepFuncs then 
		for sfI,sfunc in pairs(self.StepFuncs) do
		sfunc(self,dtime) 
		end
	end
if lPos and obj:is_valid() then

	--core.add_particle({
	--	pos = lPos,
	--	expirationtime = 1.5,
        --  	acceleration = {x=math.random(-10.0,10.0)/10, y=math.random(25.0,50.0)/10, z=math.random(-10.0,10.0)/10},
	--	size = (1 * (self.force/3))+4,
	--	collisiondetection = true,
	--	texture = "rangedweapons_boom_smokeball.png",
     	--	animation = {type="vertical_frames", aspect_w=8, aspect_h=8, length = 1.55,},
	--	glow = 14,
	--})

	local RC = core.raycast(lPos,obj:get_pos(), true, true)
	for InWay in RC do
		if InWay and InWay.type=="node" then 
				--RWeapons_ex.ProjectileBlockHit(self,core.get_pointed_thing_position(InWay,false),core.get_pointed_thing_position(InWay,true))
				RWeapons_ex.ProjectileBlockHit(self,core.get_pointed_thing_position(InWay,false),core.get_pointed_thing_position(InWay,true),InWay.intersection_point)

		end
		if self.LastNodeName~="" and core.get_node(pos).name=="air" then
			if self.force and self.force>1 then
				local nodeDef = core.registered_nodes[self.LastNodeName]
					local LnodeDef = core.registered_nodes[self.LastNodeName]
					local LndGroups = LnodeDef.groups
						if LndGroups["water"] and self.StepFuncs and self.StepFuncs["InLiquid"] then
						self.StepFuncs["InLiquid"] = nil 
						end
				if nodeDef and nodeDef.OnProjectileExit then nodeDef.OnProjectileExit(pos,self) end 
				self.LastNodeName = ""
			end
		end
		

		if (not self.IgnoreEnts) and InWay and InWay.type=="object" and ((InWay.ref:get_luaentity() and not RWeapons_ex.ExcludedEntities[InWay.ref:get_luaentity().name]) or ((not InWay.ref:get_luaentity()) and (InWay.ref ~= self.owner or self.life_timer > 1.0) )) then 
		if self.HitTargets == nil then self.HitTargets={} end

		if self.HitTargets[InWay.ref]==nil then
		self.HitTargets[InWay.ref] = true

		RWeapons_ex.ProjectileEntHit(self,InWay.ref,core.get_pointed_thing_position(InWay,false),core.get_pointed_thing_position(InWay,true),InWay.intersection_point)

		end
		end
	end



end

if self.object:is_valid() then
	self.lastpos = self.object:get_pos()
	RWeapons_ex.DoProjectileForce(self,dtime)
end

end 


if self.life_timer>RWeapons_ex.settings.ProjectileLifeTime then self.object:remove() end
end

core.register_entity("rangedweapons_ex_api:projectile", RW_EX_projectile) 






core.register_entity("rangedweapons_ex_api:proj_residue", {
	life_timer = 0,
	LastNode = "",
initial_properties = {
	hp_max = 420,
	glow = 0,
	physical = false,
	pointable = false,
	visual = "wielditem",
	visual_size = {x = 0.375, y = 0.375, z = 0.375},
	textures = {"rangedweapons_ex_api:bullet_res_item"},
	collide_with_objects = false,
	collisionbox = {-0.05, -0.05, -0.05, 0.05, 0.05, 0.05},
	static_save = false,
},
	on_step = function(self, dtime, moveresult)

	--if self.object:is_valid() and self.leftRes then
	--	if self.leftRes then
	--	for plr in core.objects_inside_radius(self.object:get_pos(), RWeapons_ex.settings.ResidueCollectRange) do 
	--		if plr:is_player() then
	--			local inv = plr:get_inventory()
	--			inv:add_item("main",self.ItemString or self.leftRes)
	--			self.object:remove()
	--		end
	--	end
	--	end
	--end
		if self.object:is_valid() and self.object:get_properties().physical==false then
			if self.StuckBlockPos == nil or core.get_node(self.StuckBlockPos) and 
			core.registered_nodes[core.get_node(self.StuckBlockPos).name] and
			not core.registered_nodes[core.get_node(self.StuckBlockPos).name].walkable then
				self.object:set_properties({physical=true})
				self.object:set_acceleration({x=0, y= -20, z=0})
				local sPos = self.object:get_pos() 
			end
		end


				----
				local oVel = self.object:get_velocity()
				local sPos = self.object:get_pos() 
				if oVel and oVel.y < -1 and sPos and core.registered_nodes[core.get_node(sPos).name] then
					local nodeDef = core.registered_nodes[core.get_node(sPos).name]
					local ndGroups = nodeDef.groups
						if ndGroups["water"] then
						local oVel = self.object:get_velocity()
							self.object:set_velocity({x=oVel.x, y= oVel.y * 0.95, z=oVel.z})
							self.object:set_acceleration({x=0, y= -1, z=0}) end
				end
				----


		if self.StepFunc then self.StepFunc(self,dtime) end

		self.life_timer = self.life_timer + dtime
		if self.life_timer > (self.MaxLifeTime or RWeapons_ex.settings.ResidueLifeTime[1]) then self.object:remove() end
	end,
}) 


core.register_entity("rangedweapons_ex_api:casing", {
	life_timer = 0,
	LastNode = "",
initial_properties = {
	hp_max = 420,
	glow = 0,
	physical = false,
	pointable = false,
	visual = "wielditem",
	visual_size = {x=0.125, y=0.125, z=0.325},
	textures = {"rangedweapons_ex_api:casing"},
	collide_with_objects = false,
	collisionbox = {-0.05, -0.05, -0.05, 0.05, 0.05, 0.05},
	static_save = false,
},
	on_step = function(self, dtime, moveresult)
		if self.RotDir then 
		local ogRot = self.object:get_rotation()
		self.object:set_rotation({x=ogRot.x+math.rad(self.RotDir.x),y=ogRot.y+math.rad(self.RotDir.y),z=ogRot.z+math.rad(self.RotDir.z)})
		end
	
	local lPos = self.lastpos
	local obj = self.object
	if obj and lPos and self.object:get_properties().physical==false then
		local RC = core.raycast(self.lastpos,obj:get_pos(), false, true)
		for InWay in RC do
		if InWay and InWay.type=="node" then 
			self.HitPos = core.get_pointed_thing_position(InWay,false)
			local tNode = core.get_node(self.HitPos)
			local oldVel = self.object:get_velocity()
				----
				if oldVel and oldVel.y > 0 and core.registered_nodes[tNode.name] then
					local nodeDef = core.registered_nodes[tNode.name]
					local ndGroups = nodeDef.groups
					if ndGroups["water"] then
						self.object:set_velocity({x=oldVel.x, y=oldVel.y * 0.5, z=oldVel.z})
					end
				end

				if oldVel and oldVel.y < -1 and core.registered_nodes[tNode.name] then
					local nodeDef = core.registered_nodes[tNode.name]
					local ndGroups = nodeDef.groups
						if ndGroups["water"] then
							if self.RotDir then 
								local rd = self.RotDir
								self.RotDir = {x = rd.x*0.9,y = rd.y*0.9,z = rd.z*0.9}
							end
								self.object:set_velocity({x=oldVel.x*0.85, y= oldVel.y * 0.85, z=oldVel.z*0.85})
								self.object:set_acceleration({x=0, y= -1, z=0})

							if self.HitWater == nil then
								self.HitWater = true
								local hPos = self.HitPos
							core.add_particle({
								pos = {x=hPos.x,y=hPos.y + 1,z=hPos.z},
								expirationtime = 0.4,
								size = 12,
								collisiondetection = true,
								vertical = false,
								texture = "rw_water_splash.png",
     								animation = {type="vertical_frames", aspect_w=8, aspect_h=8, length = 0.425,},
								vertical = true,
								glow = 0,
							})
							end
						end
				end
				----


			if tNode.name and core.registered_nodes[tNode.name] then 
				if core.registered_nodes[tNode.name].walkable==true then
				if self.canBounce then
					if oldVel.y < 0 then
					self.object:add_velocity({x=oldVel.x*-0.25,y=-oldVel.y * 1.75,z=oldVel.z*-0.25})
						if oldVel.y < -4 then
						core.sound_play("rw_casing_fall", {
							object = obj, 
							gain = 0.1*-oldVel.y, 
							pitch = 0.8 + (math.random(0,40)/100),
							max_hear_distance = 32,
						}, true) 
						end
						if self.object:get_velocity().y < 1 then
							self.object:set_properties({physical=true})
							self.object:set_velocity({x=0,y=0,z=0})
							self.RotDir = {x=0,y=0,z=0}
						end
					end
				else
						self.object:set_properties({physical=true})
						self.object:set_velocity({x=0,y=0,z=0})
						self.RotDir = {x=0,y=0,z=0}		
				end
				end
			end
		end end
	end
	if self.object:is_valid() then
		self.lastpos = self.object:get_pos()
	
		--if self.leftShell and self.object:get_properties().physical==true then
		--for plr in core.objects_inside_radius(obj:get_pos(), RWeapons_ex.settings.ResidueCollectRange) do 
		--	if plr:is_player() then
		--		local inv = plr:get_inventory()
		--		inv:add_item("main",self.leftShell)
		--		self.object:remove()
		--	end
		--end
		--end
	end

		self.life_timer = self.life_timer + dtime
		if self.object:is_valid() and self.life_timer > (self.MaxLifeTime or RWeapons_ex.settings.CasingLifeTime[1]) then self.object:remove() end
	end,
}) 



core.register_entity("rangedweapons_ex_api:wieldGun", {
	life_timer = 0,
	LastNode = "",
initial_properties = {
	hp_max = 420,
	glow = 0,
	physical = false,
	pointable = false,
	visual = "wielditem",
	visual_size = {x=0.2, y=0.2, z=0.2},
	textures = {"rw_ex_realguns:beretta"},
	static_save = false,
},
}) 