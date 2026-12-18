mob/proc/Cooler_Trans()
	var/trans_time = 19

	if(src.upkeep == 4)
		trans_time = 4

	if(src.doing)
		return
	if(src.KO)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 1500000)
				src.safe = 1
				src.doing = 1
				src.icon_state = "enrage"
				src.frozen = 1
				Quake_Effect(src,duration=50,strength=1)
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

				view(6) << "<font color = white>[src.name]'s power surges as they morph into their Super Form!"
				src.icon_state = ""
				src.icon = 'Cooler - Form 2.dmi'
				new/obj/techs/Overlays/Crater_Small(src.loc)
				src.underlays -= aura
				src.underlays += ssj_aura
				spawn(25) src.underlays -= ssj_aura
				src.form_1 = 1
				src.frozen = 0
				src.doing = 0
				src.safe = 0
				src.FORM1_EXP()
//				src.Transformation_Strain()
				return
		if(!src.form_2)
			if(src.powerlevel_max >= 15000000)
				src.safe = 1
				src.doing = 1
				src.icon_state = "enrage"
				src.frozen = 1
				Quake_Effect(src,duration=50,strength=1)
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

				view(6) << "<font color = white>[src.name]'s power surges as they morph into their Ultra Form!"
				src.icon_state = ""
				src.icon = 'Cooler - Form 3.dmi'
				new/obj/techs/Overlays/Crater_Small(src.loc)
				src.underlays -= aura
				src.underlays += ssj_aura
				spawn(25) src.underlays -= ssj_aura
				src.form_2 = 1
				src.frozen = 0
				src.doing = 0
				src.safe = 0
				return
		if(!src.form_3)
			if(src.powerlevel_max >= 65000000)
				src.safe = 1
				src.doing = 1
				src.icon_state = "enrage"
				src.frozen = 1
				Quake_Effect(src,duration=50,strength=1)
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

				view(6) << "<font color = white>[src.name]'s power surges as they morph into their 100% Power Form!"
				src.icon_state = ""
				src.icon = 'Cooler - Form 4.dmi'
				new/obj/techs/Overlays/Crater_Small(src.loc)
				src.underlays -= aura
				src.underlays += ssj_aura
				spawn(25) src.underlays -= ssj_aura
				src.form_3 = 1
				src.frozen = 0
				src.doing = 0
				src.safe = 0
				return
		if(!src.form_4)
			if(src.powerlevel_max >= 100000000)
				src.safe = 1
				src.doing = 1
				src.icon_state = "enrage"
				src.frozen = 1
				Quake_Effect(src,duration=50,strength=1)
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

				view(6) << "<font color = white>[src.name]'s power surges as they morph into their Fire Form Form!"
				src.icon_state = ""
				src.icon = 'Cooler - Form 5.dmi'
				new/obj/techs/Overlays/Crater_Small(src.loc)
				src.underlays -= aura
				src.underlays += ssj_aura
				spawn(25) src.underlays -= ssj_aura
				src.form_4 = 1
				src.frozen = 0
				src.doing = 0
				src.safe = 0
				return
		if(!src.form_5)
			if(src.powerlevel_max >= 180000000)
				src.safe = 1
				src.doing = 1
				src.icon_state = "enrage"
				src.frozen = 1
				Quake_Effect(src,duration=50,strength=1)
				sleep(trans_time)

				src.powerlevel = src.powerlevel_max
				src.ki = src.ki_max
				src.strength = src.strength_max
				src.defence = src.defence_max

				src.powerlevel *= 83
				src.ki *= 83
				src.strength *= 83
				src.defence *= 83

				src.speed = 2.8

				view(6) << "<font color = white>[src.name]'s power surges as they morph into their Metal Form!"
				src.icon_state = ""
				src.icon = 'Cooler - Form 6.dmi'
				new/obj/techs/Overlays/Crater_Small(src.loc)
				src.underlays -= aura
				src.underlays += ssj_aura
				spawn(25) src.underlays -= ssj_aura
				src.form_5 = 1
				src.frozen = 0
				src.doing = 0
				src.safe = 0
				return
		if(!src.form_6)
			if(src.powerlevel_max >= 380000000)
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

				src.powerlevel *= 83
				src.ki *= 83
				src.strength *= 83
				src.defence *= 83

				src.speed = 2.8

				view(6) << "<font color = white>[src.name]'s power surges as they morph into their Ultimate Form!"
				src.icon_state = ""
				src.icon = 'Cooler Form - 7.dmi'
				new/obj/techs/Overlays/Crater_Small(src.loc)
				src.underlays -= aura
				src.underlays += ssj_aura
				spawn(25) src.underlays -= ssj_aura
				src.form_6 = 1
				src.frozen = 0
				src.doing = 0
				src.safe = 0
				return


