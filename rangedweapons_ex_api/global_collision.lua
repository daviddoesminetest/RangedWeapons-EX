

RWeapons_ex.ColNodeGroups = {
	["leaves"] = {
		pen_resistance = {["default"]=0.04},
		res_IsMult = true,
		OnProjInside = function(pos,proj)
for i = 1,math.random(3,6) do
	core.add_particle({
		pos = pos,
		velocity = {x=math.random(-15,15)/10, y=math.random(20,40)/10, z=math.random(-15,15)/10},
          acceleration = {x=math.random(-5,5)/10, y=math.random(-8,-16)/10, z=math.random(-5,5)/10},
		expirationtime = math.random(2,4), 
		size = math.random(6,9), 
		collisiondetection = true,
		collision_removal = false,
		vertical = false,
		texture = "rangedweapons_leaf.png",
          animation = {type="vertical_frames", aspect_w=8, aspect_h=8, length = 0.8,},
		glow = 0,
	})
	end
	end
	},
	["water"] = {pen_resistance = {["default"]=0.05},res_IsMult = true,},
	["soil"] = {pen_resistance = {["default"]=90},},
	["sand"] = {pen_resistance = {["default"]=75},},
	["cracky"] = {
		pen_resistance = {["default"]=200,[3]=200,[2]=300,[1]=400},
	},
	["wool"] = {pen_resistance = {["default"]=20}},
	["plant"] = {pen_resistance = {["default"]=0.04},res_IsMult = true},
	["rw_block_proj"] = {pen_resistance = {["default"]=10000},},
	["rw_pass_proj"] = {pen_resistance = {["default"]=0},},
}


RWeapons_ex.ColNodes = {
	["default:glass"] = {
		pen_resistance = 35,
	},
	["doors:door_glass_a"] = {pen_resistance = 10},
	["doors:door_glass_b"] = {pen_resistance = 10},
	["doors:door_glass_c"] = {pen_resistance = 10},
	["doors:door_glass_d"] = {pen_resistance = 10},
	["xpanes:pane"] = {pen_resistance = 10},
	["xpanes:pane_flat"] = {pen_resistance = 10},
	["default:obsidian_glass"] = {
		pen_resistance = 500,
	}
}

RWeapons_ex.ColMobs = {
	["mobs_monster:sand_monster"] = {pen_resistance = 50,},
	["mobs_monster:dirt_monster"] = {pen_resistance = 75,},
	["mobs_animal:chicken"] = {pen_resistance = 40,},
	["mobs_animal:rat"] = {pen_resistance = 25,},
	["mobs_monster:oerkki"] = {pen_resistance = 100,type = "unholy"},

	["mobs_mc:skeleton"] = {pen_resistance = 100,type = "undead"},
	["mobs_mc:wither_skeleton"] = {pen_resistance = 100,type = "undead"},
	["mobs_mc:stray"] = {pen_resistance = 100,type = "undead"},
	["mobs_mc:husk"] = {pen_resistance = 100,type = "undead"},
	["mobs_mc:drowned"] = {pen_resistance = 100,type = "undead"},
	["mobs_mc:zombie"] = {pen_resistance = 100,type = "undead"},
	["mobs_mc:villager_zombie"] = {pen_resistance = 100,type = "undead"},
	["mobs_mc:zombified_piglin"] = {pen_resistance = 100,type = "undead"},
	["mobs_mc:skeleton_horse"] = {pen_resistance = 100,type = "undead"},
	["mobs_mc:zombie_horse"] = {pen_resistance = 100,type = "undead"},
	["mobs_mc:witherskeleton"] = {pen_resistance = 100,type = "undead"},
	["mobs_mc:ghast"] = {pen_resistance = 100,type = "undead"},
	["mobs_mc:wither"] = {pen_resistance = 100,type = "undead"},
	["mobs_mc:witch"] = {pen_resistance = 100,type = "unholy"},
	["mobs_mc:piglin"] = {pen_resistance = 100,type = "unholy"},
	["mobs_mc:piglin_brute"] = {pen_resistance = 100,type = "unholy"},

	["nssm:werewolf"] = {pen_resistance = 100,type = "lycan"},
	["nssm:white_werewolf"] = {pen_resistance = 100,type = "lycan"},
	["nssm:morde"] = {pen_resistance = 100,type = "unholy"},
	["nssm:morlu"] = {pen_resistance = 100,type = "unholy"},
	["nssm:morvy"] = {pen_resistance = 100,type = "unholy"},
	["nssm:morbat1"] = {pen_resistance = 100,type = "unholy"},
	["nssm:morbat2"] = {pen_resistance = 100,type = "unholy"},
	["nssm:morwa"] = {pen_resistance = 100,type = "unholy"},
	["nssm:signosigno"] = {pen_resistance = 100,type = "unholy"},
	["nssm:morgre"] = {pen_resistance = 100,type = "unholy"},
	["nssm:morgut"] = {pen_resistance = 100,type = "unholy"},
	["nssm:mordain"] = {pen_resistance = 100,type = "unholy"},

	["infectious:zombie"] = {pen_resistance = 100,type = "undead"},
	["infectious:brute"] = {pen_resistance = 100,type = "undead"},
	["infectious:infected_brute"] = {pen_resistance = 100,type = "undead"},
	["infectious:boss_support"] = {pen_resistance = 100,type = "undead"},
	["infectious:boss_lightning"] = {pen_resistance = 100,type = "undead"},
	["infectious:boss_fire"] = {pen_resistance = 100,type = "unholy"},
	["infectious:boss_wither"] = {pen_resistance = 100,type = "unholy"},

	["infectious:zombified_bat"] = {pen_resistance = 30,type = "undead"},
	["infectious:zombified_cat"] = {pen_resistance = 60,type = "undead"},
	["infectious:zombified_cow"] = {pen_resistance = 100,type = "undead"},
	["infectious:zombified_fox"] = {pen_resistance = 70,type = "undead"},
	["infectious:zombified_pig"] = {pen_resistance = 100,type = "undead"},
	["infectious:zombified_rat"] = {pen_resistance = 25,type = "undead"},
	["infectious:zombified_frog"] = {pen_resistance = 25,type = "undead"},
	["infectious:zombified_wolf"] = {pen_resistance = 80,type = "undead"},
	["infectious:zombified_horse"] = {pen_resistance = 100,type = "undead"},
	["infectious:zombified_sheep"] = {pen_resistance = 100,type = "undead"},
	["infectious:zombified_turkey"] = {pen_resistance = 60,type = "undead"},
	["infectious:zombified_chicken"] = {pen_resistance = 40,type = "undead"},
	["infectious:zombified_opossum"] = {pen_resistance = 35,type = "undead"},
	["infectious:zombified_reindeer"] = {pen_resistance = 35,type = "undead"},
	["infectious:zombified_song_bird"] = {pen_resistance = 25,type = "undead"},
	["infectious:zombified_grizzly_bear"] = {pen_resistance = 150,type = "undead"},
}

function RWeapons_ex.SpawnBlockColParticles(pos,BlockName)
local partTexture = (core.registered_nodes[BlockName] and core.registered_nodes[BlockName].tiles and core.registered_nodes[BlockName].tiles[1]) or nil
	if partTexture then
		if partTexture.name then partTexture = partTexture.name end
	for i=1,math.random(6,8) do
	local pSize = math.random(2,4)
	core.add_particle({
		pos = pos,
		velocity = {x=math.random(-3.0,3.0), y=math.random(2.0,5.0), z=math.random(-3.0,3.0)},
          	acceleration = {x=math.random(-3.0,3.0), y=math.random(-10.0,-15.0), z=math.random(-3.0,3.0)},
		expirationtime = 0.5,
		size = pSize/2,
		collisiondetection = true,
		vertical = false,
		texture = ""..partTexture.."^[resize:"..pSize.."x"..pSize.."".."",
		glow = 0,
	})
	end
end end 

function RWeapons_ex.SpawnProjBreakParticles(pos,ProjItem)
local partTexture = (core.registered_items[ProjItem] and core.registered_items[ProjItem].inventory_image) or nil
	if partTexture then
		if partTexture.name then partTexture = partTexture.name end
	for i=1,math.random(6,8) do
	core.add_particle({
		pos = pos,
		velocity = {x=math.random(-5.0,5.0), y=math.random(2.0,6.0), z=math.random(-5.0,3.0)},
          	acceleration = {x=math.random(-3.0,3.0), y=math.random(-10.0,-17.5), z=math.random(-3.0,3.0)},
		expirationtime = 0.675,
		size = 2,
		collisiondetection = true,
		vertical = false,
		texture = ""..partTexture.."^[resize:16x16".."^[sheet:4x4:"..math.random(0,3)..","..math.random(0,3).."",
		glow = 0,
	})
	end
end end 


local regNodes = core.registered_nodes


local waterEnter = function(pos,proj)
	local tPos = {x=pos.x,y=pos.y+1,z=pos.z}
	local tNode = core.get_node(tPos)
	local sNode = core.get_node(pos)
	if sNode.name~=tNode.name and core.registered_nodes[tNode.name] and core.registered_nodes[tNode.name].walkable==false then
	
	pos.y = pos.y + 1.5
	if proj and proj.object and proj.object:is_valid() then
		local prpos = proj.object:get_pos()
		pos.x = prpos.x
		pos.z = prpos.z
	end
 
	core.add_particle({
		pos = pos,
		expirationtime = 0.4,
		size = 24,
		collisiondetection = true,
		vertical = false,
		texture = "rw_water_splash.png",
     		animation = {type="vertical_frames", aspect_w=8, aspect_h=8, length = 0.425,},
		vertical = true,
		glow = 0,
	})
	end
end

if regNodes["default:water_source"] then
core.override_item("default:water_source",{ 
	OnProjectileEnter = waterEnter,
})
end
if regNodes["mcl_core:water_source"] then
core.override_item("mcl_core:water_source",{ 
	OnProjectileEnter = waterEnter,
})
end

local lavaEnter = function(pos,proj)
	local tPos = {x=pos.x,y=pos.y+1,z=pos.z}
	local tNode = core.get_node(tPos)
	local sNode = core.get_node(pos)
	if sNode.name~=tNode.name and core.registered_nodes[tNode.name] and core.registered_nodes[tNode.name].walkable==false then
	
	pos.y = pos.y + 0.875
	if proj and proj.object:is_valid() then
		local prpos = proj.object:get_pos()
		pos.x = prpos.x
		pos.z = prpos.z
	end
 
	core.add_particle({
		pos = pos,
		expirationtime = 0.4,
		size = 12,
		collisiondetection = true,
		vertical = false,
		texture = "rw_lava_splash.png",
     		animation = {type="vertical_frames", aspect_w=8, aspect_h=8, length = 0.425,},
		vertical = true,
		glow = 7,
	})
	end
end


if regNodes["tnt:gunpowder"] then
core.override_item("tnt:gunpowder",{ 
	OnProjectileHit = function(pos,proj)
		core.set_node(pos, {name = "tnt:gunpowder_burning"})
	end,
})
end
if regNodes["default:lava_source"] then
core.override_item("default:lava_source",{ 
	OnProjectileEnter = lavaEnter
})
end
if regNodes["mcl_core:lava_source"] then
core.override_item("mcl_core:lava_source",{ 
	OnProjectileEnter = lavaEnter
})
end
if regNodes["mcl_nether:nether_lava_source"] then
core.override_item("mcl_nether:nether_lava_source",{ 
	OnProjectileEnter = lavaEnter
})
end

if regNodes["mesecons_button:button_off"] then
core.override_item("mesecons_button:button_off",{ 
	OnProjectileEnter = function(pos,proj)
		local node = core.get_node(pos)
		core.swap_node(pos, {name = "mesecons_button:button_on", param2=node.param2})
		mesecon.receptor_on(pos, mesecon.rules.buttonlike_get(node))
		core.sound_play("mesecons_button_push", { pos = pos }, true)
		core.get_node_timer(pos):start(1)
	end
})
end