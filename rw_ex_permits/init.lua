if RWeapons_ex.settings.permits then 

RWeapons_ex.Permits = {}
local RWdefaulPermit = RWeapons_ex.settings.permitLV or 1

RWeapons_ex.ShootChecks["permit"] = function(player)
	local pName = player:get_player_name()
	local permitLV = RWeapons_ex.Permits[pName]
	local pPos = player:get_pos()
	if permitLV < (RWeapons_ex.GetRangedCaps(player).PermitTier or 1) then
		if permitLV <= -1 then
			if permitLV == -2 then 
				core.chat_send_player(player:get_player_name(),"You are forbidden from using ranged weapons or even getting a permit for them.")
			else
				core.chat_send_player(player:get_player_name(),"You are forbidden from using ranged weapons.")
			end
		else
			core.chat_send_player(player:get_player_name(),"You need a higher tier permit to use this weapon.")
		end
		return false
	else
		return true
	end
end

function RWeapons_ex.SetGunPermLVL(player,lvl)
	if lvl==0 then
		RWeapons_ex.Permits[player:get_player_name()] = RWdefaulPermit
	else
		RWeapons_ex.Permits[player:get_player_name()] = lvl
	end
	player:get_meta():set_int("rw_permit_lv",lvl)
end


core.register_on_joinplayer(function(player)
	local pName = player:get_player_name()
	RWeapons_ex.Permits[pName] = player:get_meta():get_int("rw_permit_lv")
		if RWeapons_ex.Permits[pName] == 0 then
		RWeapons_ex.Permits[pName] = RWdefaulPermit
		end
end)

core.register_chatcommand("gunpermit", {
	description = ("Set someone's gun permit tier.\n /gunpermit <name> <tier>\nset [tier] to '1~5' to allow player to use weapons from the chosen or lower tier\n tier 1: most non-gun ranged weapons\n tier 2: Pistols and semi-auto/bolt action rifles\n tier 3: shotguns, automatic firearms and precision rifles\n tier 4: explosives\n tier 5: power weapons.\n\nset to '0' for player to use the tier from 'RWdefaulPermit' setting.\nset to '-1' to forbid the player from using ANY ranged weapon at all\nset to '-2' to also forbid the player from using gun permit cards."),
	privs = {ban = true},
	func = function(name,input)
			local space = string.find(input," ")
			if space then
				local target = string.sub(input,1,space-1)
				local tier = string.sub(input,space+1,string.len(input))
				local gotPlayer = core.get_player_by_name(target)
				if gotPlayer then
					local tierNum = tonumber(tier)
					if tierNum then
						if tierNum<=0 then
							if tierNum==0 then core.chat_send_player(target,"Your gun permit has been revoked.") 
							elseif tierNum==-1 then core.chat_send_player(target,"You have been forbiden from using ranged weapons.") 
							elseif tierNum==-2 then core.chat_send_player(target,"You have been forbiden from using ranged weapons or even getting a permit for them.") 
							end
						else
							core.chat_send_player(target,"Your gun permit tier has been set to "..tierNum.."")
						end
						RWeapons_ex.SetGunPermLVL(gotPlayer,tierNum)
						return true, ("Set "..target.."'s gun permit tier to "..(tier or "idk") )
					else
						return false, ("You need to input a tier number after player name.")
					end
				else
					return false, ("No such player.")
				end
			else
				return false, ("You need to input a player name and a number.")
			end
	end,
})

function RWeapons_ex.UseGunPermit(player,itemstack,lvl)
	local currTier = player:get_meta():get_int("rw_permit_lv")
	if currTier==-2 or RWdefaulPermit==-2 then
	core.chat_send_player(player:get_player_name(),"You are forbidden from getting a gun permit.")
	else
		if currTier<lvl and (currTier~=0 or RWdefaulPermit<lvl) then
			RWeapons_ex.SetGunPermLVL(player,lvl)
			core.chat_send_player(player:get_player_name(),"You are now permitted to use Tier "..lvl.." ranged weapons.")
			itemstack:take_item()
		else
			core.chat_send_player(player:get_player_name(),"Your gun permit tier is already equal to or greater than this card's")
		end
	end
	return itemstack
end

core.register_craftitem("rw_ex_permits:permit_t2", {
	description = "Tier 2 Gun Permit Card,\n"..core.colorize("#00FFFF", "Grants you permision to use Tier 2 ranged weapons.\nSuch as pistols."),
	inventory_image = "rangedweapons_permit_T2.png",
	on_use = function(itemstack, player, pointed_thing)
		return RWeapons_ex.UseGunPermit(player,itemstack,2)
	end,
})
core.register_craftitem("rw_ex_permits:permit_t3", {
	description = "Tier 3 Gun Permit Card,\n"..core.colorize("#00FFFF", "Grants you permision to use Tier 3 ranged weapons.\nSuch as automatic firearms, shotguns and precision rifles."),
	inventory_image = "rangedweapons_permit_T3.png",
	on_use = function(itemstack, player, pointed_thing)
		return RWeapons_ex.UseGunPermit(player,itemstack,3)
	end,
})
core.register_craftitem("rw_ex_permits:permit_t4", {
	description = "Tier 4 Gun Permit Card,\n"..core.colorize("#00FFFF", "Grants you permision to use Tier 4 ranged weapons.\n(That's pretty much just any kind of explosive)"),
	inventory_image = "rangedweapons_permit_T4.png",
	on_use = function(itemstack, player, pointed_thing)
		return RWeapons_ex.UseGunPermit(player,itemstack,4)
	end,
})
core.register_craftitem("rw_ex_permits:permit_t5", {
	description = "Tier 5 Gun Permit Card,\n"..core.colorize("#00FFFF", "Grants you permision to use Tier 5 ranged weapons.\nSuch as power guns."),
	inventory_image = "rangedweapons_permit_T5.png",
	on_use = function(itemstack, player, pointed_thing)
		return RWeapons_ex.UseGunPermit(player,itemstack,5)
	end,
})

end