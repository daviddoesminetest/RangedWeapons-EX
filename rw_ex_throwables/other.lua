core.register_tool("rw_ex_throwables:javelin", {
	description = "Flint Javelin",
	range = 5,
	tool_capabilities = {
		full_punch_interval = 1.5,
		max_drop_level=0,
		punch_attack_uses = 200,
		groupcaps={
			snappy={times={[2]=1.4, [3]=0.40}, uses=1, maxlevel=1},
		},
		damage_groups = {fleshy=5},
	},
	wield_scale = {x=2.0,y=2.0,z=1.0},
	inventory_image = "rangedweapons_javelin.png",
	residue = "rw_ex_throwables:javelin",
	residueChance = 100,
	residueLevel = 1,
	Do_RW_EX_step = RWeapons_ex.MainStep_Throwable,
	RW_EX_crosshair = "rangedweapons_crosshair.png",
	extra_desc = core.colorize("#aaffaa","Thrown using RMB.\nCan also be used as a melee weapon.\n5 Melee damage, 5 node reach, 1.5 Full Punch Interval."),
	ranged_capabilities = {
		damage = {fleshy=8,knockback = 10},
		crit = 8,
		durability = 200,
		velocity = 30,
		accuracy = 90,
		cooldown = 0.15,
		pen_mult_mob = 1.75,
		pen_mult_node = 0.75,
		chargeTime = 1.0,
		forceLoss = 120,
		zoom = 1.25,
		ShotEntInitProps = {
			glow=0,
			visual="mesh",
			textures = {"rangedweapons_flint_javelin_throw.png"},
			mesh="rw_javelin.obj",
			visual_size = {x=6.25,y=6.25,z=6.25},
			backface_culling=false
		},
		SaveItemSTR = true,
	},
	on_secondary_use = function(itemstack, player, pointed_thing)
		RWeapons_ex.currMouseButton[player:get_player_name()] = "RMB"
		RWeapons_ex.YeetUse(itemstack, player, pointed_thing)
		RWeapons_ex.UpdateWieldEnt(player,"Arm_Right",{pos={x=0.0,y=5.4,z=-0.5},rot={x=-90, y=315, z=95}})
	end,
	RW_anim = RWeapons_ex.commonAnims["javelin"],
	groups = {["rw_throwable"]=1,["rw_throwtool"]=1}
})

