turf/NewFloors
	icon = 'New Floor.dmi'
	name = ""

	NewFloor_1_1
		icon_state = "new floor 10"
		density = 0
	NewFloor_11
		icon_state = "new floor 11"
		density = 0
	NewFloor_12
		icon_state = "new floor 12"
		density = 0
	NewFloor_13
		icon_state = "new floor 13"
		density = 0
	NewFloor_14
		icon_state = "new floor 14"
		density = 0
	NewFloor_15
		icon_state = "new floor 15"
		density = 0
	NewFloor_16
		icon_state = "new floor 16"
		density = 0
	NewFloor_17
		icon_state = "new floor 17"
		density = 0
	NewFloor_18
		icon_state = "new floor 18"
		density = 0
	NewFloor_19
		icon_state = "new floor 19"
		density = 0

	Safe_Zone
		density = 0
		Entered(var/obj/O)
			if(istype(O,/obj/hell_flash/))
				del(O)
			if(istype(O,/obj/Demon_Ki_Blast/))
				del(O)
			if(istype(O,/obj/Ki_Blast/))
				del(O)
			if(istype(O,/mob/Monster/Cell_Jr/))
				del(O)
			if(istype(O,/obj/death_beam/))
				del(O)
			if(istype(O,/obj/Fat_Wrap/))
				del(O)
			if(istype(O,/obj/beam_cannon/))
				del(O)
			if(istype(O,/obj/light_grenade/))
				del(O)
			if(istype(O,/obj/acid_burn/))
				del(O)
			if(istype(O,/obj/hyper_tornado/))
				del(O)
			if(istype(O,/obj/Rocket_Fist/))
				del(O)
			if(istype(O,/obj/techs/beam/Big_Bang_Kamehameha/))
				del(O)
			if(istype(O,/obj/techs/beam/x100_Kamehameha/))
				del(O)
			if(istype(O,/obj/techs/beam/x1000_Kamehameha/))
				del(O)
			if(istype(O,/obj/Distructo_Disk/))
				del(O)
			if(istype(O,/obj/final_flash/))
				del(O)
			if(istype(O,/obj/galick_gun/))
				del(O)
			if(istype(O,/obj/techs/beam/Kamehameha/))
				del(O)
			if(istype(O,/obj/masenko/))
				del(O)
			if(istype(O,/obj/MB/))
				del(O)
			if(istype(O,/mob/Monster/Split_form/))
				del(O)
			if(istype(O,/mob/Monster/Clone_Simulator_NPC))
				del(O)
			if(istype(O,/obj/techs/beam/Super_Kamehameha/))
				del(O)
			if(istype(O,/obj/techs/beam/x100_Kamehameha/))
				del(O)
			if(istype(O,/obj/death_beam4/))
				del(O)
			if(istype(O,/obj/sbbk/))
				del(O)
			if(istype(O,/obj/burning_attack/))
				del(O)
			if(istype(O,/obj/big_bang/))
				del(O)
			if(istype(O,/obj/blast_wave/))
				del(O)
			if(istype(O,/obj/Dragon_Fist/))
				del(O)