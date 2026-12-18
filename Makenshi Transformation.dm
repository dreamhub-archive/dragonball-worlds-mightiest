mob/proc/Makenshi_Trans()
	var/trans_time = 50

	if(src.upkeep == 5)
		trans_time = 5

	if(src.doing)
		return
	if(src.KO)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 8000000)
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
				src.icon = 'Makenshi Intense Form.dmi'
				new/obj/techs/Overlays/Crater_Small(src.loc)
				src.underlays -= aura
				src.underlays += ssj_aura
				spawn(25) src.underlays -= ssj_aura
				src.form_1 = 1
				src.frozen = 0
				src.doing = 0
				src.safe = 0
				return
		else
			if(!src.form_2)
				if(src.powerlevel_max >= 25000000)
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

					src.powerlevel = src.powerlevel_max
					src.powerlevel *= 66
					src.ki *= 66
					src.strength *= 66
					src.defence *= 66

					src.speed = 3
					src.underlays -= aura
					src.underlays += ssj_aura
					spawn(25) src.underlays -= ssj_aura
					view(6) << "<font color = white>[src.name]'s power surges as they morph into their Dark Form!"
					src.icon_state = ""
					src.icon = 'Makenshi Dark  Form.dmi'
					new/obj/techs/Overlays/Crater_Small(src.loc)

					src.form_2 = 1
					src.frozen = 0
					src.doing = 0
					src.safe = 0
					return
			else
				if(!src.form_3)
					if(src.powerlevel_max >= 95000000)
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

						src.powerlevel = src.powerlevel_max
						src.powerlevel *= 77
						src.ki *= 77
						src.strength *= 77
						src.defence *= 77

						src.speed = 2.5

						src.overlays += small_purple_elec
						src.underlays -= aura
						src.underlays += ssj_aura
						spawn(25) src.underlays -= ssj_aura
						view(6) << "<font color =white>[src.name]'s power surges as they morph into their Final Dark Form!"
						src.icon_state = ""
						src.icon = 'Makenshi True Dark Form.dmi'
						new/obj/techs/Overlays/Crater_Small(src.loc)
						src.form_3 = 1
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						return
				else
					if(!src.form_4)
						if(src.powerlevel_max >= 195000000)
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

							src.powerlevel *= 98
							src.ki *= 98
							src.strength *= 98
							src.defence *= 98

							src.speed = 3.8

							src.overlays -= small_purple_elec
							src.overlays += big_purple_elec
							src.underlays -= aura
							src.underlays += ssj_aura
							spawn(25) src.underlays -= ssj_aura
							view(6) << "<font color = #800080>[src.name]'s power surges as they morph into their 100% Full Power Form!"
							src.icon_state = ""
							src.icon = 'Makenshi True nigga.dmi'
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.form_4 = 1
							src.frozen = 0
							src.doing = 0
							src.safe = 0
							return