turf/iceturf
	icon = 'iceturfs.dmi'
	name = ""

	ice_1
		icon_state = "a1"
		density = 1
	ice_2
		icon_state = "a2"
		density = 1
	ice_3
		icon_state = "a3"
		density = 1
	ice_4
		icon_state = "a4"
		density = 1
	ice_5
		icon_state = "a5"
		density = 1
	ice_6
		icon_state = "a6"
		density = 1
	ice_7
		icon_state = "a7"
		density = 0
	ice_8
		icon_state = "a8"
		density = 0
	ice_9
		icon_state = "a9"
		density = 0
	ice_10
		icon_state = "a10"
		density = 0
	ice_11
		icon_state = "a11"
		density = 0
	ice_12
		icon_state = "a12"
		density = 0
	ice_13
		icon_state = "a13"
		density = 0
	ice_14
		icon_state = "a14"
		density = 0
	ice_15
		icon_state = "a15"
		density = 0
	ice_16
		icon_state = "a16"
		density = 0
	ice_17
		icon_state = "a17"
		density = 0
	ice_18
		icon_state = "a18"
		density = 0
	ice_19
		icon_state = "a19"
		density = 0
	ice1_20
		icon_state = "b1"
		density = 0
	ice1_21
		icon_state = "b2"
		density = 0
	ice1_22
		icon_state = "b3"
		density = 0
	ice1_23
		icon_state = "b4"
		density = 0
	ice2_24
		icon_state = "c1"
		density = 0
	ice2_25
		icon_state = "c2"
		density = 0
	ice2_26
		icon_state = "d1"
		density = 0
	ice3_27
		icon_state = "d2"
		density = 0
	ice3_28
		icon_state = "d3"
		density = 0
	ice3_29
		icon_state = "d4"
		density = 0
	ice3_30
		icon_state = "e1"
		density = 0
	ice4_31
		icon_state = "e2"
		density = 0


turf/Tower
	icon = 'towerclouds.dmi'

	TowerClouds
		name = "towerclouds"
		density = 1
		Enter()
			if(!usr)return
			usr << "You fall down through the clouds down back to earth!"
			usr.loc = locate(190,215,1)
			return