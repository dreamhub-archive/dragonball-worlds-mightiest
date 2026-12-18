mob/proc/Bojack_Trans()


	if(src.doing)
		return
	if(src.KO)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 10000000)
				src.safe = 1
				src.doing = 1
				src.icon_state = "enrage"
				src.frozen = 1
				Quake_Effect(src,duration=50,strength=1)
				sleep(50)

				src.powerlevel = src.powerlevel_max
				src.ki = src.ki_max
				src.strength = src.strength_max
				src.defence = src.defence_max

				src.powerlevel *= 98
				src.ki *= 97
				src.strength *= 98
				src.defence *= 98

				src.speed = 1.5

				src.overlays += small_blue_elec
				src.underlays -= aura
				src.underlays += aura_ultimate
				src.overlays += new /obj/Overlays/AuraTop
				spawn(25) src.underlays -= aura_ultimate
				spawn(25) src.overlays -= new /obj/Overlays/AuraTop
				view(6) << "<font color = green>[src.name] Transform into his Final Form!"
				src.icon_state = ""
				src.icon = 'Bojack Rage.dmi'
				new/obj/techs/Overlays/Crater_Center(src.loc)
				src.form_1 = 1
				src.frozen = 0
				src.doing = 0
				src.safe = 0
				return