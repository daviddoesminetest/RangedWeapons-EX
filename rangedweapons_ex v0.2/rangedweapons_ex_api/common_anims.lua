RWeapons_ex.commonAnims = {
["pistol"] = {
	["idle"] = {
		steps={
			{	
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}} },
			duration=0.05},
			{	
			["Arm_Right"]={ rot={x={24,24},y={18,18},z={0,0}} },
			duration=0.075},
		},
		endAction = "stretch",
		excludeLeftArm = true,
	},
	["aim"] = {excludeLeftArm = true},
	["shoot"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={20,30},y={-10,10},z={-10,10}} },
			duration=0.4},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.6},
		},
		endAction = "finish",
		excludeLeftArm = true,
	},
	["reload_start"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={46,50},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={20,24},z={-2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={48,52},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-100,-104},y={20,24},z={-2,2}} },
			duration=0.3},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.1},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.2},

		},
		endAction = "stretch",
	},
	["equip"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={-200,-208},y={-12,-18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={-160,-156},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
		},
		endAction = "finish",
	},
},
["magnum"] = {
	["idle"] = {
		steps={
			{	
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}} },
			duration=0.05},
			{	
			["Arm_Right"]={ rot={x={24,24},y={18,18},z={0,0}} },
			duration=0.075},
		},
		endAction = "stretch",
		excludeLeftArm = true,
	},
	["aim"] = {"yes"},
	["shoot"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.1},
			{
			["Arm_Right"]={ rot={x={40,50},y={-10,10},z={-10,10}} },
			["Arm_Left"]={ rot={x={40,50},y={-10,10},z={-10,10}} },
			duration=0.25},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.75},
		},
		endAction = "finish",
	},
	["reload_start"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={46,50},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={20,24},z={-2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={48,52},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-100,-104},y={20,24},z={-2,2}} },
			duration=0.3},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.1},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.2},

		},
		endAction = "stretch",
	},
	["equip"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={-200,-208},y={-12,-18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={-160,-156},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
		},
		endAction = "finish",
	},
},
["revolver"] = {
	["idle"] = {
		steps={
			{	
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}} },
			duration=0.05},
			{	
			["Arm_Right"]={ rot={x={24,24},y={18,18},z={0,0}} },
			duration=0.075},
		},
		endAction = "stretch",
		excludeLeftArm = true,
	},
	["aim"] = {"yes"},
	["shoot"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.1},
			{
			["Arm_Right"]={ rot={x={40,50},y={-10,10},z={-10,10}} },
			["Arm_Left"]={ rot={x={40,50},y={-10,10},z={-10,10}} },
			duration=0.25},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.75},
		},
		endAction = "finish",
	},
	["load"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={24,28},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-70,-74},y={20,24},z={-2,2}} },
			duration=0.5},
			{
			["Arm_Right"]={ rot={x={4,6},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={20,22},y={-2,2},z={-2,2}} },
			duration=0.6},
		},
		endAction = "finish",
	},
	["reload_start"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={20,25},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={10,12},y={20,24},z={-2,2}} },
			duration=0.4},
			{
			["Arm_Right"]={ rot={x={10,15},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={30,34},y={20,24},z={-2,2}} },
			duration=0.4},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.2},

		},
		endAction = "finish",
	},
	["equip"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={-200,-208},y={-12,-18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={-160,-156},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
		},
		endAction = "finish",
	},
},
["rifle"] = {
	["idle"] = {
		steps={
			{	
			["Arm_Right"]={ rot={x={-12,-12},y={-16,-16},z={0,0}}, },
			["Arm_Left"]={ rot={x={-12,-12},y={-2,-24},z={0,0}}, },
			duration=0.05},
			{	
			["Arm_Right"]={ rot={x={-12,-12},y={-16,-16},z={0,0}}, },
			["Arm_Left"]={ rot={x={-12,-12},y={-24,-24},z={0,0}}, },
			duration=0.075},
		},
		endAction = "stretch",
	},
	["aim"] = {"yes"},
	["shoot"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={12,18},y={-6,6},z={-6,6}} },
			["Arm_Left"]={ rot={x={12,18},y={-6,6},z={-6,6}} },
			duration=0.8},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=1.2},
		},
		endAction = "finish",
	},
	["reload_start"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={46,50},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={20,24},z={-2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={48,52},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-100,-104},y={20,24},z={-2,2}} },
			duration=0.3},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.1},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.2},

		},
		endAction = "stretch",
	},
	["equip"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={-200,-208},y={-12,-18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={-160,-156},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
		},
		endAction = "finish",
	},
},
["slow_rifle"] = {
	["idle"] = {
		steps={
			{	
			["Arm_Right"]={ rot={x={-12,-12},y={-16,-16},z={0,0}}, },
			["Arm_Left"]={ rot={x={-12,-12},y={-2,-24},z={0,0}}, },
			duration=0.05},
			{	
			["Arm_Right"]={ rot={x={-12,-12},y={-16,-16},z={0,0}}, },
			["Arm_Left"]={ rot={x={-12,-12},y={-24,-24},z={0,0}}, },
			duration=0.075},
		},
		endAction = "stretch",
	},
	["aim"] = {"yes"},
	["shoot"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={12,18},y={-6,6},z={-6,6}} },
			["Arm_Left"]={ rot={x={12,18},y={-6,6},z={-6,6}} },
			duration=0.3},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.7},
		},
		endAction = "finish",
	},
	["reload_start"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={46,50},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={20,24},z={-2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={48,52},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-100,-104},y={20,24},z={-2,2}} },
			duration=0.3},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.1},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.2},

		},
		endAction = "stretch",
	},
	["equip"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={-200,-208},y={-12,-18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={-160,-156},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
		},
		endAction = "finish",
	},
},
["bolt_rifle"] = {
	["idle"] = {
		steps={
			{	
			["Arm_Right"]={ rot={x={-12,-12},y={-16,-16},z={0,0}}, },
			["Arm_Left"]={ rot={x={-12,-12},y={-2,-24},z={0,0}}, },
			duration=0.05},
			{	
			["Arm_Right"]={ rot={x={-12,-12},y={-16,-16},z={0,0}}, },
			["Arm_Left"]={ rot={x={-12,-12},y={-24,-24},z={0,0}}, },
			duration=0.075},
		},
		endAction = "stretch",
	},
	["aim"] = {"yes"},
	["shoot"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={40,44},y={-6,6},z={-6,6}} },
			["Arm_Left"]={ rot={x={40,44},y={-6,6},z={-6,6}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.3},
			{
			["Arm_Right"]={ rot={x={4,4},y={0,0},z={0,0}} },
			["Arm_Left"]={ rot={x={-5,-5},y={0,0},z={0,0}} },
			duration=0.1},
			{
			["Arm_Right"]={ rot={x={20,25},y={-5,5},z={-25,-30}}, },
			["Arm_Left"]={ rot={x={20,25},y={30,34},z={-25,-30}}, },
			duration=0.3},
			{
			["Arm_Right"]={ rot={x={0,0},y={-5,5},z={-5,5}}, },
			["Arm_Left"]={ rot={x={0,0},y={-5,5},z={-5,5}}, },
			duration=0.3},
			{
			["Arm_Right"]={ rot={x={0,0},y={-5,5},z={-5,5}}, },
			["Arm_Left"]={ rot={x={0,0},y={-5,5},z={-5,5}}, },
			duration=0.2},
		},
		endAction = "finish",
	},
	["reload_start"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={46,50},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={20,24},z={-2,2}} },
			duration=0.05},
			{
			["Arm_Right"]={ rot={x={48,52},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-90,-96},y={20,24},z={-2,2}} },
			duration=0.1},
			{
			["Arm_Right"]={ rot={x={8,8},y={0,0},z={0,0}} },
			["Arm_Left"]={ rot={x={-10,-10},y={0,0},z={0,0}} },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={8,8},y={0,0},z={0,0}} },
			["Arm_Left"]={ rot={x={-10,-10},y={0,0},z={0,0}} },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={4,4},y={0,0},z={0,0}} },
			["Arm_Left"]={ rot={x={-5,-5},y={0,0},z={0,0}} },
			duration=0.1},
			{
			["Arm_Right"]={ rot={x={4,4},y={0,0},z={0,0}} },
			["Arm_Left"]={ rot={x={-5,-5},y={0,0},z={0,0}} },
			duration=0.1},
			{
			["Arm_Right"]={ rot={x={20,25},y={-5,5},z={-25,-30}}, },
			["Arm_Left"]={ rot={x={20,25},y={30,34},z={-25,-30}}, },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={0,0},y={-5,5},z={-5,5}}, },
			["Arm_Left"]={ rot={x={0,0},y={-5,5},z={-5,5}}, },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={0,0},y={-5,5},z={-5,5}}, },
			["Arm_Left"]={ rot={x={0,0},y={-5,5},z={-5,5}}, },
			duration=0.1},
		},
		endAction = "finish",
	},
	["equip"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={-200,-208},y={-12,-18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={-160,-156},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
		},
		endAction = "finish",
	},
},
["shotgun"] = {
	["idle"] = {
		steps={
			{	
			["Arm_Right"]={ rot={x={-12,-12},y={-16,-16},z={0,0}}, },
			["Arm_Left"]={ rot={x={-12,-12},y={-2,-24},z={0,0}}, },
			duration=0.05},
			{	
			["Arm_Right"]={ rot={x={-12,-12},y={-16,-16},z={0,0}}, },
			["Arm_Left"]={ rot={x={-12,-12},y={-24,-24},z={0,0}}, },
			duration=0.075},
		},
		endAction = "stretch",
	},
	["aim"] = {"yes"},
	["shoot"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={20,30},y={-10,10},z={-10,10}} },
			["Arm_Left"]={ rot={x={20,30},y={-10,10},z={-10,10}} },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.25},
			{
			["Arm_Right"]={ rot={x={10,15},y={-5,5},z={-5,5}}, },
			["Arm_Left"]={ rot={x={10,15},y={24,28},z={-5,5}}, },
			duration=0.25},
			{
			["Arm_Right"]={ rot={x={0,0},y={-5,5},z={-5,5}}, },
			["Arm_Left"]={ rot={x={0,0},y={-5,5},z={-5,5}}, },
			duration=0.25},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.2},
		},
		endAction = "finish",
	},
	["reload_start"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.5},
			{
			["Arm_Right"]={ rot={x={16,20},y={-5,5},z={-5,5}}, },
			["Arm_Left"]={ rot={x={16,20},y={24,28},z={-5,5}}, },
			duration=0.6},

		},
		endAction = "finish",
	},
	["load"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={24,28},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-100,-104},y={20,24},z={-2,2}} },
			duration=0.5},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.75},
		},
		endAction = "finish",
	},
	["equip"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={-200,-208},y={-12,-18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={-160,-156},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
		},
		endAction = "finish",
	},
},
["semi_shotgun"] = {
	["idle"] = {
		steps={
			{	
			["Arm_Right"]={ rot={x={-12,-12},y={-16,-16},z={0,0}}, },
			["Arm_Left"]={ rot={x={-12,-12},y={-2,-24},z={0,0}}, },
			duration=0.05},
			{	
			["Arm_Right"]={ rot={x={-12,-12},y={-16,-16},z={0,0}}, },
			["Arm_Left"]={ rot={x={-12,-12},y={-24,-24},z={0,0}}, },
			duration=0.075},
		},
		endAction = "stretch",
	},
	["aim"] = {"yes"},
	["shoot"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={20,30},y={-10,10},z={-10,10}} },
			["Arm_Left"]={ rot={x={20,30},y={-10,10},z={-10,10}} },
			duration=0.4},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.6},
		},
		endAction = "finish",
	},
	["reload_start"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.5},
			{
			["Arm_Right"]={ rot={x={16,20},y={-5,5},z={-5,5}}, },
			["Arm_Left"]={ rot={x={16,20},y={24,28},z={-5,5}}, },
			duration=0.6},

		},
		endAction = "finish",
	},
	["load"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={24,28},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-100,-104},y={20,24},z={-2,2}} },
			duration=0.5},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.75},
		},
		endAction = "finish",
	},
	["equip"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={-200,-208},y={-12,-18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={-160,-156},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
		},
		endAction = "finish",
	},
},
["pwr_rifle"] = {
	["idle"] = {
		steps={
			{	
			["Arm_Right"]={ rot={x={-12,-12},y={-16,-16},z={0,0}}, },
			["Arm_Left"]={ rot={x={-12,-12},y={-2,-24},z={0,0}}, },
			duration=0.05},
			{	
			["Arm_Right"]={ rot={x={-12,-12},y={-16,-16},z={0,0}}, },
			["Arm_Left"]={ rot={x={-12,-12},y={-24,-24},z={0,0}}, },
			duration=0.075},
		},
		endAction = "stretch",
	},
	["aim"] = {"yes"},
	["shoot"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=1.1},
		},
		endAction = "finish",
	},
	["reload_start"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={46,50},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={20,24},z={-2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={48,52},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-100,-104},y={20,24},z={-2,2}} },
			duration=0.3},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.1},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.2},

		},
		endAction = "stretch",
	},
	["equip"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={-200,-208},y={-12,-18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={-160,-156},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
		},
		endAction = "finish",
	},
},
["pwr_rifle_slow"] = {
	["idle"] = {
		steps={
			{	
			["Arm_Right"]={ rot={x={-12,-12},y={-16,-16},z={0,0}}, },
			["Arm_Left"]={ rot={x={-12,-12},y={-2,-24},z={0,0}}, },
			duration=0.05},
			{	
			["Arm_Right"]={ rot={x={-12,-12},y={-16,-16},z={0,0}}, },
			["Arm_Left"]={ rot={x={-12,-12},y={-24,-24},z={0,0}}, },
			duration=0.075},
		},
		endAction = "stretch",
	},
	["aim"] = {"yes"},
	["shoot"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.2},
		},
		endAction = "finish",
	},
	["reload_start"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={46,50},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={20,24},z={-2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={48,52},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-100,-104},y={20,24},z={-2,2}} },
			duration=0.3},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.1},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.2},

		},
		endAction = "stretch",
	},
	["equip"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={-200,-208},y={-12,-18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={-160,-156},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
		},
		endAction = "finish",
	},
},
["pwr_pistol"] = {
	["idle"] = {
		steps={
			{	
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}} },
			duration=0.05},
			{	
			["Arm_Right"]={ rot={x={24,24},y={18,18},z={0,0}} },
			duration=0.075},
		},
		endAction = "stretch",
		excludeLeftArm = true,
	},
	["aim"] = {excludeLeftArm = true},
	["shoot"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=1.0},
		},
		endAction = "finish",
		excludeLeftArm = true,
	},
	["reload_start"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={46,50},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={20,24},z={-2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={48,52},y={20,24},z={-2,2}} },
			["Arm_Left"]={ rot={x={-100,-104},y={20,24},z={-2,2}} },
			duration=0.3},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={6,8},y={-2,2},z={-2,2}} },
			["Arm_Left"]={ rot={x={-10,-12},y={-2,2},z={-2,2}} },
			duration=0.1},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}}, },
			duration=0.2},

		},
		endAction = "stretch",
	},
	["equip"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={-200,-208},y={-12,-18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
			{
			["Arm_Right"]={ rot={x={-160,-156},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			["Arm_Left"]={ rot={x={-190,-192},y={12,18},z={-2,2}},NoPointing=true,NotAbsolute=true },
			duration=0.15},
		},
		endAction = "finish",
	},
},
["bow"] = {
	["shoot"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={10,10},y={15,15},z={0,0}} },
			["Arm_Left"]={ rot={x={30,30},y={-25,-25},z={0,0}} },
			duration=0.15},
			{
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}},NoPointing=true },
			["Arm_right"]={ rot={x={0,0},y={0,0},z={0,0}},NoPointing=true },
			duration=0.2},
		},
		endAction = "finish",
	},
	["charge"] = {	
		steps={
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}} },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}} },
			duration=0.05},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}} },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}} },
			duration=0.05},

			{
			["Arm_Right"]={ rot={x={2,2},y={-2,-2},z={2,2}},pos={x={0,0},y={0,0},z={1,1}} },
			["Arm_Left"]={ rot={x={4,4},y={4,4},z={2,2}},pos={x={0,0},y={0,0},z={0,0}} },
			duration=0.25},
			{
			["Arm_Right"]={ rot={x={5,5},y={-5,-5},z={5,5}},pos={x={0,0},y={0,0},z={1,1}} },
			["Arm_Left"]={ rot={x={8,8},y={8,8},z={5,5}},pos={x={0,0},y={0,0},z={0,0}} },
			duration=0.25},
			{
			["Arm_Right"]={ rot={x={8,8},y={-8,-8},z={8,8}},pos={x={0,0},y={0,0},z={2,2}} },
			["Arm_Left"]={ rot={x={12,12},y={12,12},z={8,8}},pos={x={0,0},y={0,0},z={0,0}} },
			duration=0.25},
			{
			["Arm_Right"]={ rot={x={10,10},y={-10,-10},z={10,10}},pos={x={0,0},y={0,0},z={2,2}} },
			["Arm_Left"]={ rot={x={16,16},y={16,16},z={10,10}},pos={x={0,0},y={0,0},z={0,0}} },
			duration=0.25},

			{
			["Arm_Right"]={ rot={x={10,10},y={-10,-10},z={10,10}},pos={x={0,0},y={0,0},z={2,2}}  },
			["Arm_Left"]={ rot={x={16,16},y={16,16},z={10,10}},pos={x={0,0},y={0,0},z={0,0}} },
			duration=0.05},
		},
		endAction = "stretch",
	},
},
["crossbow"] = {
	["aim"] = {"yes"},
	["shoot"] = {
		steps={
			{
			["Arm_Right"]={ rot={x={10,10},y={15,15},z={0,0}} },
			["Arm_Left"]={ rot={x={10,10},y={15,15},z={0,0}} },
			duration=0.15},
			{
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}},NoPointing=true },
			["Arm_right"]={ rot={x={0,0},y={0,0},z={0,0}},NoPointing=true },
			duration=0.2},
		},
		endAction = "finish",
	},
	["charge"] = {	
		steps={
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}} },
			["Arm_Left"]={ rot={x={0,0},y={0,0},z={0,0}} },
			duration=0.05},
			{
			["Arm_Right"]={ rot={x={-2,-2},y={0,0},z={0,0}} },
			["Arm_Left"]={ rot={x={-2,-2},y={0,0},z={0,0}},pos={x={0,0},y={1,1},z={1,1}} },
			duration=0.05},

			{
			["Arm_Right"]={ rot={x={-2,-2},y={-2,-2},z={2,2}},pos={x={0,0},y={-1,-1},z={1,1}} },
			["Arm_Left"]={ rot={x={-2,-2},y={4,4},z={2,2}},pos={x={0,0},y={0,0},z={1,1}} },
			duration=0.25},
			{
			["Arm_Right"]={ rot={x={-2,-2},y={-5,-5},z={5,5}},pos={x={0,0},y={-1,-1},z={1,1}} },
			["Arm_Left"]={ rot={x={-2,-2},y={8,8},z={5,5}},pos={x={0,0},y={0,0},z={1,1}} },
			duration=0.25},
			{
			["Arm_Right"]={ rot={x={-3,-3},y={-8,-8},z={8,8}},pos={x={0,0},y={-1,-1},z={2,2}} },
			["Arm_Left"]={ rot={x={-3,-3},y={12,12},z={8,8}},pos={x={0,0},y={0,0},z={1,1}} },
			duration=0.25},
			{
			["Arm_Right"]={ rot={x={-3,-3},y={-10,-10},z={10,10}},pos={x={0,0},y={-1,-1},z={2,2}} },
			["Arm_Left"]={ rot={x={-3,-3},y={16,16},z={10,10}},pos={x={0,0},y={0,0},z={1,1}} },
			duration=0.25},

			{
			["Arm_Right"]={ rot={x={-3,-3},y={-10,-10},z={10,10}},pos={x={0,0},y={-1,-1},z={2,2}}  },
			["Arm_Left"]={ rot={x={-3,-3},y={16,16},z={10,10}},pos={x={0,0},y={0,0},z={1,1}} },
			duration=0.05},
		},
		endAction = "stretch",
	},
},
["repeater"] = {
	["charge"] = {"yes"},
},
["javelin"] = {
	["charge"] = {	
		steps={
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}} },
			duration=0.05},
			{
			["Arm_Right"]={ rot={x={0,0},y={0,0},z={0,0}} },
			duration=0.05},
			{
			["Arm_Right"]={ rot={x={20,20},y={-2,-2},z={2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={20,20},y={-2,-2},z={2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={40,40},y={-2,-2},z={2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={60,60},y={-2,-2},z={2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={80,80},y={-2,-2},z={2,2}} },
			duration=0.2},
			{
			["Arm_Right"]={ rot={x={80,80},y={-2,-2},z={2,2}} },
			duration=0.1},
		},
		endAction = "stretch",
		excludeLeftArm = true,
	},

},
}

