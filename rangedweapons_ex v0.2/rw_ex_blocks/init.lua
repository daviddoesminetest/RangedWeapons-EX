

RWeapons_ex.GetMapBlockSTR = function(pos)
	return "x"..math.floor(pos.x/16).."y"..math.floor(pos.y/16).."z"..math.floor(pos.z/16)
end

if RWeapons_ex.settings.antigun then
RWeapons_ex.NoGunMapBlocks = {}
RWeapons_ex.ShootChecks["gun_block"] = function(player)
	local pPos = player:get_pos()
	if pPos and RWeapons_ex.NoGunMapBlocks[RWeapons_ex.GetMapBlockSTR({x=pPos.x+0.5,y=pPos.y+1.0,z=pPos.z+0.5})] then
		core.chat_send_player(player:get_player_name(),"Ranged weapons are prohibited in this area.")
		return false
	else
		return true
	end
end
function RWeapons_ex.AddAntiGunMarkerEnt(pos)
		local fPos = {x=math.floor(pos.x/16)*16,y=math.floor(pos.y/16)*16,z=math.floor(pos.z/16)*16}
		local tempmarker = core.add_entity({x=fPos.x+7.5,y=fPos.y+7.5,z=fPos.z+7.5},"rangedweapons_ex_api:wieldGun")
		tempmarker:set_properties({
			visual = "cube",
			backface_culling = false,
			use_texture_alpha = true,
			glow = 15,
			visual_size = {x = 16.05, y = 16.05, z = 16.05},
			textures = {"rangedweapons_gun_forcefield.png","rangedweapons_gun_forcefield.png","rangedweapons_gun_forcefield.png",
					"rangedweapons_gun_forcefield.png","rangedweapons_gun_forcefield.png","rangedweapons_gun_forcefield.png"},
		})
		core.after(10, function() if tempmarker and tempmarker:is_valid() then tempmarker:remove() end end)
end

local AGBlock_name = "Anti-gun block\n"..core.colorize("#00FFFF", "Prevents people from using ranged weapons in MapBlock this node is placed at")

--I WAS BORED, HAD AN IDEA, AND THOUGHT IT WAS FUNNY, OK??!
if math.random(1,100) == 1 then AGBlock_name = "Glockblock\n"..core.colorize("#00FFFF", "Prevents you from having fun") end 

core.register_node("rw_ex_blocks:antigun_block", {
	description = AGBlock_name,
	tiles = {"rangedweapons_antigun_block.png"},
	groups = {choppy = 3, oddly_breakable_by_hand = 3},
	sounds = RWeapons_ex.sounds.stone(),
	on_place = function(itemstack, placer, pointed_thing)
		local ptAbove = pointed_thing.above
		local pName = placer and placer:get_player_name() or ""
		if RWeapons_ex.NoGunMapBlocks[RWeapons_ex.GetMapBlockSTR(ptAbove)] then
			core.chat_send_player(pName,"This MapBlock is already protected from ranged weapons.")
			return
		end
		local node = core.get_node(pointed_thing.under)
		local ptAbove = pointed_thing.above
		if (not pointed_thing) or pointed_thing.type ~= "node" then
			return itemstack
		end
		if core.is_protected(ptAbove,pName) then
			core.record_protection_violation(ptAbove,pName)
			return
		end
		core.add_node(ptAbove, {name = "rw_ex_blocks:antigun_block"})
		RWeapons_ex.AddAntiGunMarkerEnt(ptAbove)
		RWeapons_ex.NoGunMapBlocks[RWeapons_ex.GetMapBlockSTR(ptAbove)] = true
		if not core.is_creative_enabled(pName) then
			itemstack:take_item()
		end
	end,
	on_destruct = function(pos, oldnode)
		if RWeapons_ex.NoGunMapBlocks[RWeapons_ex.GetMapBlockSTR(pos)] then
			RWeapons_ex.NoGunMapBlocks[RWeapons_ex.GetMapBlockSTR(pos)] = nil
		end
	end,
})
core.register_lbm({
	name = "rw_ex_blocks:anti_gun_block_check",
	nodenames = {"rw_ex_blocks:antigun_block"},
	run_at_every_load = true,
	action = function(pos, node)
		RWeapons_ex.NoGunMapBlocks[RWeapons_ex.GetMapBlockSTR(pos)] = true
	end
})
end

core.register_node("rw_ex_blocks:forcefield_all", {
	description = "Everyting-Forcefield\n"..core.colorize("#00FFFF", "Lets neither projectiles, nor creatures pass."),
	tiles = {{
			name = "rangedweapons_forcefield_all.png",
			backface_culling = true,
			animation = {type = "vertical_frames",aspect_w = 16,aspect_h = 16,length = 0.75,},
		}},
	drawtype = "glasslike",
	paramtype = "light",
	light_source = 7,
	sunlight_propagates = true,
	use_texture_alpha = "blend",
	sounds = RWeapons_ex.sounds.stone(),
	on_blast = function(pos)
		return
	end,
	groups = {rw_block_proj=1,oddly_breakable_by_hand = 3},
})
core.register_node("rw_ex_blocks:forcefield_projectile", {
	description = "Projectile Forcefield\n"..core.colorize("#00FFFF", "Lets creatures pass, but not projectiles."),
	tiles = {{
			name = "rangedweapons_forcefield_projectile.png",
			backface_culling = true,
			animation = {type = "vertical_frames",aspect_w = 16,aspect_h = 16,length = 0.75,},
		}},
	drawtype = "glasslike",
	paramtype = "light",
	light_source = 7,
	sunlight_propagates = true,
	use_texture_alpha = "blend",
	walkable = false,
	sounds = RWeapons_ex.sounds.stone(),
	on_blast = function(pos)
		return
	end,
	groups = {rw_block_proj=1,oddly_breakable_by_hand = 3},
})
core.register_node("rw_ex_blocks:forcefield_mob", {
	description = "Creature Forcefield\n"..core.colorize("#00FFFF", "Lets projectiles pass, but not creatures."),
	tiles = {{
			name = "rangedweapons_forcefield_mob.png",
			backface_culling = true,
			animation = {type = "vertical_frames",aspect_w = 16,aspect_h = 16,length = 0.75,},
		}},
	drawtype = "glasslike",
	paramtype = "light",
	light_source = 7,
	sunlight_propagates = true,
	use_texture_alpha = "blend",
	sounds = RWeapons_ex.sounds.stone(),
	on_blast = function(pos)
		return
	end,
	groups = {rw_pass_proj=1,oddly_breakable_by_hand = 3},
})


if RWeapons_ex.boom then
core.register_node("rw_ex_blocks:powder_keg", {
		description = "Powder Keg\n"..core.colorize("#00FFFF", "It will cause a terrain-damaging explosion, if hit by a projectile"),
	tiles = {
		"rangedweapons_barrel_top.png",
		"rangedweapons_barrel_top.png",
		"rangedweapons_barrel_side.png",
		"rangedweapons_barrel_side.png",
		"rangedweapons_barrel_side.png",
		"rangedweapons_barrel_side.png"
	},
	drawtype = "nodebox",
	paramtype = "light",
	paramtype2 = "facedir",
	groups = {choppy = 3, oddly_breakable_by_hand = 3,flammable = 3},
	on_blast = function(pos)
		core.swap_node(pos, {name = "air"})
		core.after(0.2,function() RWeapons_ex.boom(nil,pos, {radius = 3}) end)
	end,
	_on_blast = function(pos)
		core.swap_node(pos, {name = "air"})
		core.after(0.2,function() RWeapons_ex.boom(nil,pos, {radius = 3}) end)
	end,
	OnProjectileHit = function(pos,proj)
		core.swap_node(pos, {name = "air"})
		RWeapons_ex.boom(proj.owner or nil,pos, {radius = 3})
	end,
	on_ignite = function(pos, igniter)
		RWeapons_ex.boom(igniter or nil,pos, {radius = 3})
	end,
	on_burn = function(pos)
		RWeapons_ex.boom(nil,pos, {radius = 3})
	end,
	_on_burn = function(pos)
		RWeapons_ex.boom(nil,pos, {radius = 3})
	end,
	on_place = core.rotate_node,
	sounds = RWeapons_ex.sounds.wood(),
	node_box = {
		type = "fixed",
		fixed = {
			{-0.1875, -0.5, -0.5, 0.1875, 0.5, 0.5}, -- NodeBox1
			{-0.5, -0.5, -0.1875, 0.5, 0.5, 0.1875}, -- NodeBox2
			{-0.4375, -0.5, -0.3125, 0.4375, 0.5, 0.3125}, -- NodeBox3
			{-0.3125, -0.5, -0.4375, 0.3125, 0.5, 0.4375}, -- NodeBox4
			{-0.375, -0.5, -0.375, 0.375, 0.5, 0.375}, -- NodeBox5
		}
	}
})
end

