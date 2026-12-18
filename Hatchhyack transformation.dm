mob/proc/Hatchhyack_Trans()
	var/trans_time = 18

	if(src.upkeep == 4)
		trans_time = 4

	if(src.doing)
		return
	if(src.KO)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 75000000)
				src.safe = 1
				src.doing = 1
				src.icon_state = "enrage"
				src.frozen = 1
				Quake_Effect(src,duration=30,strength=1)
				sleep(trans_time)

				src.powerlevel = src.powerlevel_max
				src.ki = src.ki_max
				src.strength = src.strength_max
				src.defence = src.defence_max

				src.powerlevel *= 33
				src.ki *= 33
				src.strength *= 33
				src.defence *= 33

				src.speed = 3.8

				view(6) << "<font color = white>[src.name]'s power surges as they morph into their Enraged Form!"
				src.icon_state = ""
				src.icon = 'Hatchhyack2.dmi'
				new/obj/techs/Overlays/Crater_Small(src.loc)
				src.underlays -= aura
				src.underlays += ssj_aura
				src.underlays -= sh2_aura
				src.underlays -= sn_aura
				src.underlays -= sa_aura
				spawn(25) src.underlays -= ssj_aura
				src.form_1 = 1
				src.frozen = 0
				src.doing = 0
				src.safe = 0
				return
		if(!src.form_2)
			if(src.powerlevel_max >= 52000000)
				src.safe = 1
				src.doing = 1
				src.icon_state = "enrage"
				src.frozen = 1
				Quake_Effect(src,duration=30,strength=1)
				sleep(trans_time)

				src.powerlevel = src.powerlevel_max
				src.ki = src.ki_max
				src.strength = src.strength_max
				src.defence = src.defence_max

				src.powerlevel *= 33
				src.ki *= 33
				src.strength *= 33
				src.defence *= 33

				src.speed = 3.8

				view(6) << "<font color = white>[src.name]'s power surges as they morph into their 100% Form!"
				src.icon_state = ""
				src.icon = 'Hatchhyack2.dmi'
				new/obj/techs/Overlays/Crater_Small(src.loc)
				src.underlays -= aura
				src.underlays += ssj_aura
				src.underlays -= sh2_aura
				src.underlays -= sn_aura
				src.underlays -= sa_aura
				spawn(25) src.underlays -= ssj_aura
				src.form_2 = 1
				src.frozen = 0
				src.doing = 0
				src.safe = 0
				return
		if(!src.form_3)
			if(src.powerlevel_max >= 92000000)
				src.safe = 1
				src.doing = 1
				src.icon_state = "enrage"
				src.frozen = 1
				Quake_Effect(src,duration=30,strength=1)
				sleep(trans_time)

				src.powerlevel = src.powerlevel_max
				src.ki = src.ki_max
				src.strength = src.strength_max
				src.defence = src.defence_max

				src.powerlevel *= 73
				src.ki *= 73
				src.strength *= 83
				src.defence *= 93

				src.speed = 2.8

				view(6) << "<font color = white>[src.name]'s power surges as they morph into their 100% Full Power Form!"
				src.icon_state = ""
				src.icon = 'Hatchhyack3.dmi'
				new/obj/techs/Overlays/Crater_Small(src.loc)
				src.underlays -= aura
				src.underlays += ssj_aura
				src.underlays -= sh2_aura
				src.underlays -= sn_aura
				src.underlays -= sa_aura
				spawn(25) src.underlays -= ssj_aura
				src.form_3 = 1
				src.frozen = 0
				src.doing = 0
				src.safe = 0
				return