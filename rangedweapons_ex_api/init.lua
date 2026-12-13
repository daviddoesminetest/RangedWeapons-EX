RWeapons_ex = {}

RWeapons_ex.OnUnequipped = {}
RWeapons_ex.OnEquipped = {}

RWeapons_ex.KBmult = 1.0
RWeapons_ex.PlayerAnims = {}
RWeapons_ex.wieldEnts = {}
RWeapons_ex.UsedPhysicsMod = ""
RWeapons_ex.AmmoGroupNames = {}
RWeapons_ex.HitMarkers = {}
RWeapons_ex.eyeHs = {}
RWeapons_ex.crafts_data = {}
RWeapons_ex.matGroups = {}
RWeapons_ex.formsData = {}
RWeapons_ex.playerAmmos = {}
RWeapons_ex.playerAmmoRes = {}
RWeapons_ex.gunIcons = {}
RWeapons_ex.gunCrosshairs = {}
RWeapons_ex.gunAimOvers = {}
RWeapons_ex.Recoils = {}
RWeapons_ex.Sneaking = {}
RWeapons_ex.Cooldowns = {}
RWeapons_ex.wpnCharges = {}
RWeapons_ex.ReloadDelays = {}
RWeapons_ex.ammoIcons = {}
RWeapons_ex.currMouseButton = {}
RWeapons_ex.settings = {
	RecoilPitch = false,
	AmmoRecycling = 2,
	ResidueLifeTime = {5,120},
	CasingLifeTime = {3,120},
	ProjectileLifeTime = 10,
	ResidueCollectRange = 1.2,
	InvLenght = 8,
	GunHud = true,
	GunAmmoDisp = false,
	UseDurability = true,
	hitmarker = true,
	ArmAnim = true,
	enchanting = true,
	explosives = true,
	tracers = true,
	antigun = true,
	permits = false,
	permitLV = 1,
	PureRC = false,
	PartiCasings = false,
	MuzzleFlash = true,
} 
RWeapons_ex.sounds = {
	wood=function(table) table = table or {} return table end,
	stone=function(table) table = table or {} return table end
}

RWeapons_ex.gunIconOffset = {x = -92, y = -120}
RWeapons_ex.gunIconPosition = {x = 1.0, y = 1.0}

if core.settings:get("rw_hud_disp_spot") then
	local ammoRec = core.settings:get("rw_hud_disp_spot")
	if ammoRec == "bottom" then
		RWeapons_ex.gunIconOffset = {x = -92, y = -120}
		RWeapons_ex.gunIconPosition = {x = 1.0, y = 1.0}
	end
	if ammoRec == "top" then
		RWeapons_ex.gunIconOffset = {x = -112, y = 132}
		RWeapons_ex.gunIconPosition = {x = 1.0, y = 0.0}
	end
end


	if core.get_modpath("default") then
		if default.node_sound_stone_defaults then RWeapons_ex.sounds.stone = default.node_sound_stone_defaults end
		if default.node_sound_wood_defaults then RWeapons_ex.sounds.wood = default.node_sound_wood_defaults end
	end
	if core.get_modpath("mcl_sounds") then
		if mcl_sounds.node_sound_stone_defaults then RWeapons_ex.sounds.stone = mcl_sounds.node_sound_stone_defaults end
		if mcl_sounds.node_sound_wood_defaults then RWeapons_ex.sounds.wood = mcl_sounds.node_sound_wood_defaults end
	end

if core.settings:get("rw_ammo_recycling") then
	local ammoRec = core.settings:get("rw_ammo_recycling")
	if ammoRec == "high" then RWeapons_ex.settings.AmmoRecycling = 3 end
	if ammoRec == "moderate" then RWeapons_ex.settings.AmmoRecycling = 2 end
	if ammoRec == "low" then RWeapons_ex.settings.AmmoRecycling = 1 end
end

if core.settings:get("rw_recoil_pitch") and core.settings:get("rw_recoil_pitch")=="true" then RWeapons_ex.settings.RecoilPitch = true end
if core.settings:get("rw_gun_hud") and core.settings:get("rw_gun_hud")=="false" then RWeapons_ex.settings.GunHud = false end
if core.settings:get("rw_ammo_disp") and core.settings:get("rw_ammo_disp")=="true" then RWeapons_ex.settings.GunAmmoDisp = true end
if core.settings:get("rw_antigun") and core.settings:get("rw_antigun")=="false" then RWeapons_ex.settings.antigun = false end
if core.settings:get("rw_pure_rc_guns") and core.settings:get("rw_pure_rc_guns")=="true" then RWeapons_ex.settings.PureRC = true end
if core.settings:get("rw_particle_casings") and core.settings:get("rw_particle_casings")=="true" then RWeapons_ex.settings.PartiCasings = true end
if core.settings:get("rw_muzzle_flash") and core.settings:get("rw_muzzle_flash")=="false" then RWeapons_ex.settings.MuzzleFlash = false end

if core.settings:get("rw_proj_lifetime") then RWeapons_ex.settings.ProjectileLifeTime = tonumber(core.settings:get("rw_proj_lifetime")) end

if core.settings:get("rw_residue_lifetime") then 
	RWeapons_ex.settings.ResidueLifeTime[2] = tonumber(core.settings:get("rw_residue_lifetime")) 
	RWeapons_ex.settings.CasingLifeTime[2] = tonumber(core.settings:get("rw_residue_lifetime"))
end

if core.settings:get("rw_use_durability") and core.settings:get("rw_use_durability")=="false" then RWeapons_ex.settings.UseDurability = false end
if core.settings:get("rw_hitmarker") and core.settings:get("rw_hitmarker")=="false" then RWeapons_ex.settings.hitmarker = false end
if core.settings:get("rw_armanim") and core.settings:get("rw_armanim")=="false" then RWeapons_ex.settings.ArmAnim = false end
if core.settings:get("rw_enchanting") and core.settings:get("rw_enchanting")=="false" then RWeapons_ex.settings.enchanting = false end
if core.settings:get("rw_explosives") and core.settings:get("rw_explosives")=="false" then RWeapons_ex.settings.explosives = false end
if core.settings:get("rw_tracers") and core.settings:get("rw_tracers")=="false" then RWeapons_ex.settings.tracers = false end

if core.settings:get("rw_permits") and core.settings:get("rw_permits")=="true" then RWeapons_ex.settings.permits = true end
if core.settings:get("rw_permitLV") then RWeapons_ex.settings.permitLV = tonumber(core.settings:get("rw_permitLV")) end

core.register_craftitem("rangedweapons_ex_api:magazine", {
	description = "Empty Mag",
	wield_scale = {x=1.0,y=1.0,z=1.0},
	inventory_image = "rangedweapons_mag_pistol.png",
	groups = {not_in_creative_inventory = 1},
	stack_max = 1,
})

RWeapons_ex.craftBGform = "formspec_version[2]"..
		"size[14,12]"..
		"background9[1,1.25;6,10;rangedweapons_inv_inside.png;false;4]"..
		"background9[8.5,1.25;4,4;rangedweapons_inv_inside.png;false;4]"..
		"background9[8.5,6;4,3;rangedweapons_inv_inside.png;false;4]"..
		"button[8.5,10;4,1.0;do_craft;Craft]"..
		"label[3,0.75;Crafting Selection]"..
		"label[9,5.75;Materials needed:]"

RWeapons_ex.dragonCheck = 
	"size[8,8]"..
	"animated_image[2.25,1.5;4,4;dragoncheck;rangedweapons_dragon_check.png;2;200]"..
	"label[2,6;* Dragon ate your menu.]"



RWeapons_ex.ExcludedEntities = {
["__builtin:item"]=true,
["rangedweapons_ex_api:projectile"]=true,
["rangedweapons_ex_api:proj_residue"]=true,
["rangedweapons_ex_api:casing"]=true,
["equippable_accessories:equip_display"]=true,
["wield3d:wield_entity"]=true,
["mcl_chests:chest"]=true,
["rangedweapons_ex_api:wieldGun"]=true,
["3d_armor_stand:armor_entity"]=true,
}

function RWeapons_ex.UpdateSkin(player)
	local pName = player:get_player_name()
	RWeapons_ex.currSkin[pName] = player:get_properties().textures[1] or "character.png"
	if RWeapons_ex.wieldEnts[pName] and RWeapons_ex.wieldEnts[pName]["RightArmVis"] then
		RWeapons_ex.wieldEnts[pName]["RightArmVis"]:set_properties({textures={RWeapons_ex.currSkin[pName]}})
	end
	if RWeapons_ex.wieldEnts[pName] and RWeapons_ex.wieldEnts[pName]["LeftArmVis"] then
		RWeapons_ex.wieldEnts[pName]["LeftArmVis"]:set_properties({textures={RWeapons_ex.currSkin[pName]}})
	end
end

core.register_on_joinplayer(function(player)
	local name = player:get_player_name()
	local pProps = player:get_properties()
	RWeapons_ex.Recoils[name]=0
	RWeapons_ex.eyeHs[name]= pProps.eye_height

RWeapons_ex.gunCrosshairs[name] = 
	player:hud_add({
	type = "image",
	name = "gun_hud_icon",
	text = "rangedweapons_invis.png",
	scale = {x = 0.5, y = 0.5},
	position = {x = 0.5, y = 0.5},
	offset = {x = 0, y = 0},
	alignment = {x = 0, y = 0}
	})
	RWeapons_ex.UpdateSkin(player)
end)


	if core.get_modpath("mcl_util") then
		RWeapons_ex.KBmult = RWeapons_ex.KBmult * 0.25
	end
	if core.get_modpath("player_monoids") then
		RWeapons_ex.UsedPhysicsMod = "player_monoids"
	end
	if core.get_modpath("playerphysics") then
		RWeapons_ex.UsedPhysicsMod = "playerphysics"
	end
	if core.get_modpath("player_monoids") then
		RWeapons_ex.UsedPhysicsMod = "player_monoids"
	end
	if core.get_modpath("pova") then
		RWeapons_ex.UsedPhysicsMod = "pova"
	end
	if core.get_modpath("x_enchanting") and RWeapons_ex.settings.enchanting==true then

		-----
		local oldENC = XEnchanting.has_tool_group
		local x_enc_ret_func = function(self, name)
			local initRet = oldENC(self, name) 
			if core.get_item_group(name, 'rw_gun') > 0 then
       			 	return 'rw_gun'
			elseif core.get_item_group(name, 'rw_archery') > 0 then
       			 	return 'rw_archery'
			elseif core.get_item_group(name, 'rw_throwtool') > 0 then
       			 	return 'rw_throwtool'
			elseif core.get_item_group(name, 'rw_utility') > 0 then
       			 	return 'rw_utility'
			else
				return initRet
			end
		end
		XEnchanting.has_tool_group = x_enc_ret_func
		-----
	local x_enchants = XEnchanting.enchantment_defs

	x_enchants.ammo_save = {
            name = ('Ammo Conservation'),
            final_level_range = {[1] = {10,20},[2] = {15,30},[3] = {25,50}},
            level_def = {[1] = 50,[2] = 66.7,[3] = 75},
            weight = 8,
            groups = {'rw_gun','rw_archery','rw_utility'}
        }
	x_enchants.firepower = {
            name = ('Firepower'),
            final_level_range = {[1] = {1,12},[2] = {10,25},[3] = {20,40},[4] = {30,60},[5] = {40,75}},
            level_def = {[1] = 1,[2] = 2,[3] = 3,[4] = 4,[5] = 5},
            weight = 10,
            groups = {'rw_gun','rw_archery','rw_throwtool'}
        }
	x_enchants.pushing = {
            name = ('Pushing'),
            final_level_range = {[1] = {1,12},[2] = {10,25},[3] = {20,40},[4] = {30,60},[5] = {40,75}},
            level_def = {[1] = 1,[2] = 2,[3] = 3,[4] = 4,[5] = 5},
            weight = 6,
            groups = {'rw_gun','rw_archery','rw_throwtool'}
        }
	x_enchants.skeletonized = {
            name = ('Skeletonized'),
            final_level_range = {[1] = {15,25},[2] = {25,40},[3] = {30,60}},
            level_def = {[1] = 1,[2] = 2,[3] = 3},
            weight = 5,
            groups = {'rw_gun'}
        }
	x_enchants.steady = {
            name = ('Steady'),
            final_level_range = {[1] = {1,12},[2] = {10,25},[3] = {20,40},[4] = {30,60},[5] = {40,75}},
            level_def = {[1] = 0.7,[2] = 0.5,[3] = 0.35,[4] = 0.25,[5] = 0.15},
            weight = 8,
            groups = {'rw_gun'}
        }
	x_enchants.piercing = {
            name = ('Piercing'),
            final_level_range = {[1] = {10,15},[2] = {15,30},[3] = {25,45},[4] = {30,65},[5] = {45,80}},
            level_def = {[1] = 2.0,[2] = 3.0,[3] = 3.0,[4] = 4.0,[5] = 5.0},
            weight = 5,
            groups = {'rw_gun','rw_archery','rw_throwtool'},
	    incompatible = {'multishot'}
        }
	x_enchants.armor_breach = {
            name = ('Armor Breaching'),
            final_level_range = {[1] = {12,18},[2] = {16,32},[3] = {26,50},[4] = {30,75},[5] = {50,90}},
            level_def = {[1] = 12,[2] = 22,[3] = 30,[4] = 36,[5] = 40},
            weight = 4,
            groups = {'rw_gun','rw_archery','rw_throwtool'}
        }
	x_enchants.multishot = {
            name = ('Multishot'),
            final_level_range = {[1] = {15,25},[2] = {20,40},[3] = {30,60}},
            level_def = {[1] = 1,[2] = 2,[3] = 3},
            weight = 5,
            groups = {'rw_archery'},
	    incompatible = {'piercing'}
        }
	x_enchants.quickcharge = {
            name = ('Quick Charge'),
            final_level_range = {[1] = {12,24},[2] = {18,40},[3] = {28,55}},
            level_def = {[1] = 0.75,[2] = 0.625,[3] = 0.5},
            weight = 4,
            groups = {'rw_archery','rw_throwtool'},
        }
	x_enchants.executioner = {
            name = ('Executioner'),
            final_level_range = {[1] = {12,24},[2] = {18,40},[3] = {28,55}},
            level_def = {[1] = 1.0,[2] = 2.0,[3] = 3.0},
            weight = 4,
            groups = {'rw_gun','rw_archery','rw_throwtool'},
        }

function RWeapons_ex.apply_x_enchants(player,wItem)
	local pName = player:get_player_name()
	local meta = wItem:get_meta()
	local rCaps = RWeapons_ex.LastWield[pName].stats
	local enchants = core.deserialize(meta:get_string('x_enchanting')) or {}
	for _,enc in pairs(enchants) do
		if RWeapons_ex.EnchantApply[_] then
			for e,eApplied in ipairs(RWeapons_ex.EnchantApply[_]) do
			local sName = eApplied.statName
			rCaps[sName] = eApplied.ApplyFunc(rCaps[sName],enc.value)
			end
		end
	end
end
	table.insert(RWeapons_ex.OnEquipped,RWeapons_ex.apply_x_enchants)

	end

if core.get_modpath("wield3d") and wield3d_location then
local armbone = "Arm_Right"
wield3d_location["rangedweapons_ex:testberetta"] = {armbone, {x=0, y=5.5, z=1.0}, {x=-75, y=220, z=85}, true}
end



RWeapons_ex.global_craft_materials = {
	["wood"]="group:wood",
	["coal"] = "default:coal_lump",
	["tree"]="group:tree",
	["gripPlastic"]="group:tree",
	["plastic"]="group:tree",
	["gunpowder"]="default:coal_lump",
	["copper"]="default:copper_ingot",
	["brass"]="default:bronze_ingot",
	["iron"]="default:steel_ingot",
	["bronze"]="default:bronze_ingot",
	["gold"]="default:gold_ingot",
	["ironBlock"]="default:steelblock",
	["goldBlock"]="default:goldblock",
	["copperBlock"]="default:copperblock",
	["diamondBlock"]="default:diamondblock",
	["steel"]="default:steel_ingot",
	["stainlessSteel"]="default:steel_ingot",
	["lead"]="default:steel_ingot",
	["uranium"]="default:mese",
	["depletedUranium"]="default:mese_crystal",
	["diamond"]="default:diamond",
	["meseFrag"]="default:mese_crystal_fragment",
	["mese"]="default:mese_crystal",
	["meseBlock"]="default:mese",
	["silver"]="moreores:silver_ingot",
	["strongMetal"]="moreores:mithril_ingot",
	["casingPlastic"]="default:paper",
	["fiberGlass"]="default:obsidian_glass",
	["glass"]="default:glass",

	["white"]="dye:white",
	["grey"]="dye:grey",
	["dark_grey"]="dye:dark_grey",
	["black"]="dye:black",
	["violet"]="dye:violet",
	["blue"]="dye:blue",
	["cyan"]="dye:cyan",
	["dark_green"]="dye:dark_green",
	["green"]="dye:green",
	["yellow"]="dye:yellow",
	["brown"]="dye:brown",
	["orange"]="dye:orange",
	["red"]="dye:red",
	["magenta"]="dye:magenta",
	["pink"]="dye:pink",

	["silver"]="moreores:silver_ingot",
	["mithril"]="moreores:mithril_ingot",
	["string"]="farming:string",
	["leaves"]="group:leaves",
	["cheapRope"]="default:junglegrass",
	["leather"]="wool:brown",
	["stone"]="group:stone",
	["feather"]="default:paper",
	["paper"]="default:paper",
	["flint"]="default:flint",
}

	local crMats = RWeapons_ex.global_craft_materials

	if core.get_modpath("xtraores_ex") and not core.get_modpath("moreores") then
		crMats["silver"] = "xtraores_ex:silver_ingot"
		crMats["strongMetal"] = "xtraores_ex:mithril_ingot"
		crMats["mithril"] = "xtraores_ex:mithril_ingot"
	end

------
--- MineClown items (was it absolutelly necessary to scatter all the shit commonly needed for crafting, thoughout like 10 different mods ?!)
-------
	if core.get_modpath("mcl_core") then
		crMats["coal"] = "mcl_core:coal_lump"
		crMats["iron"] = "mcl_core:iron_ingot"
		crMats["lead"] = "mcl_core:iron_ingot"
		crMats["steel"] = "mcl_core:iron_ingot"
		crMats["stainlessSteel"] = "mcl_core:iron_ingot"
		crMats["gold"] = "mcl_core:gold_ingot"
		crMats["silver"] = "mcl_core:gold_ingot"
		crMats["coal"] = "mcl_core:coal_lump"
		crMats["diamond"] = "mcl_core:diamond"
		crMats["gripPlastic"]="mcl_core:lapis"
		crMats["paper"]="mcl_core:paper"
		crMats["casingPlastic"]="mcl_core:paper"
		crMats["flint"]="mcl_core:flint"
		crMats["cheapRope"]="mcl_core:flint"
		crMats["depletedUranium"] = "mcl_core:emerald"
		crMats["glass"]="mcl_core:glass"
		crMats["fiberGlass"]="mcl_core:obsidian"
		crMats["ironBlock"]="mcl_core:ironblock"
		crMats["goldBlock"]="mcl_core:goldblock"
		crMats["diamondBlock"]="mcl_core:diamondblock"
	end
	if core.get_modpath("mcl_copper") then
		crMats["copper"] = "mcl_copper:copper_ingot"
		crMats["brass"] = "mcl_copper:copper_ingot"
		crMats["bronze"] = "mcl_copper:copper_ingot"
		crMats["copperBlock"]="mcl_copper:block"
	end
	if core.get_modpath("mcl_nether") then
		crMats["meseBlock"] = "mcl_nether:netherite_scrap"
		crMats["strongMetal"] = "mcl_nether:netherite_ingot"
		crMats["mithril"] = "mcl_nether:netherite_ingot"
	end
	if core.get_modpath("mcl_amethyst") then
		crMats["meseFrag"] = "mcl_amethyst:amethyst_shard"
	end
	if core.get_modpath("mcl_farming") then
		crMats["cheapRope"] = "mcl_farming:wheat_item"
	end
	if core.get_modpath("mcl_redstone_torch") then
		crMats["mese"] = "mcl_redstone_torch:redstoneblock"
	end
	if core.get_modpath("mcl_mobitems") then
		crMats["leather"] = "mcl_mobitems:leather"
		crMats["feather"] = "mcl_mobitems:feather"
		crMats["string"] = "mcl_mobitems:string"
		crMats["gunpowder"] = "mcl_mobitems:gunpowder"
		crMats["uranium"] = "mcl_mobitems:nether_star"
	end
	if core.get_modpath("mcl_dyes") then
		crMats["white"]="mcl_dyes:white"
		crMats["grey"]="mcl_dyes:grey"
		crMats["dark_grey"]="mcl_dyes:dark_grey"
		crMats["black"]="mcl_dyes:black"
		crMats["violet"]="mcl_dyes:violet"
		crMats["blue"]="mcl_dyes:blue"
		crMats["cyan"]="mcl_dyes:cyan"
		crMats["dark_green"]="mcl_dyes:dark_green"
		crMats["green"]="mcl_dyes:green"
		crMats["yellow"]="mcl_dyes:yellow"
		crMats["brown"]="mcl_dyes:brown"
		crMats["orange"]="mcl_dyes:orange"
		crMats["red"]="mcl_dyes:red"
		crMats["magenta"]="mcl_dyes:magenta"
		crMats["pink"]="mcl_dyes:pink"
	end
-------
-------



	if core.get_modpath("moreores") then
		crMats["uranium"] = "moreores:mithril_block"
	end
	if core.get_modpath("technic") then
		crMats["lead"] = "technic:lead_ingot"
		crMats["uranium"] = "technic:uranium35_ingot"
		crMats["depletedUranium"] = "technic:uranium0_ingot"
		crMats["steel"] = "technic:carbon_steel_ingot"
		crMats["stainlessSteel"] = "technic:stainless_steel_ingot"
	end
	if core.get_modpath("basic_materials") then
		crMats["brass"] = "basic_materials:brass_ingot"
		crMats["casingPlastic"] = "basic_materials:plastic_strip"
		crMats["gripPlastic"] = "basic_materials:plastic_sheet"
		crMats["plastic"] = "basic_materials:plastic_sheet"
	end
	if core.get_modpath("tnt") then
		crMats["gunpowder"] = "tnt:gunpowder"
	end
	if core.get_modpath("mobs") then
		crMats["leather"] = "mobs:leather"
		crMats["feather"] = "group:feather"
	end




RWeapons_ex.boom = nil
if RWeapons_ex.settings.explosives == true then
	if core.get_modpath("tnt") then
		RWeapons_ex.boom = function(player,pos,def)
		tnt.boom(pos, def)
		end
	end
	if core.get_modpath("mcl_explosions") then
		RWeapons_ex.boom = function(player,pos,def)
		mcl_explosions.explode(pos, def.radius, {}, player)
		end
	end
end


local MP = core.get_modpath("rangedweapons_ex_api")
dofile(MP.."/common_anims.lua")
dofile(MP.."/global_collision.lua")
dofile(MP.."/funcs.lua")
dofile(MP.."/projectile.lua")
dofile(MP.."/step.lua")


