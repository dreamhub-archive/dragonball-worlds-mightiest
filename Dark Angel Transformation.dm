mob/proc/Dark_Angel_Trans()


	if(src.doing)
		return
	if(src.KO)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 30000000)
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

				src.powerlevel *= 31
				src.ki *= 22
				src.strength *= 28
				src.defence *= 30

				src.speed = 2.0

				src.overlays += small_blue_elec
				src.underlays -= aura
				src.underlays += ssj_aura
				spawn(25) src.underlays -= ssj_aura
				view(6) << "<font color = white>[src.name] Transform into his True Angel Form!"
				src.icon_state = ""
				src.icon = 'dark angel - form 1.dmi'
				new/obj/techs/Overlays/Crater_Center(src.loc)
				src.form_1 = 1
				src.frozen = 0
				src.doing = 0
				src.safe = 0
				return
		else
			if(!src.form_2)
				if(src.powerlevel_max >= 30000000)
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

					src.powerlevel *= 43
					src.ki *= 40
					src.strength *= 34
					src.defence *= 29

					src.speed = 1.5

					src.overlays += small_blue_elec
					src.underlays -= aura
					src.underlays += ssj_aura
					spawn(25) src.underlays -= ssj_aura
					view(6) << "<font color = white>[src.name] Unleashes and dark aura as he tranforms into his Fallen Angel Form"
					src.icon_state = ""
					src.icon = 'dark angel - form 1.dmi'
					new/obj/techs/Overlays/Crater_Center(src.loc)
					src.form_1 = 1
					src.frozen = 0
					src.doing = 0
					src.safe = 0
					return
			if(!src.form_3)
				if(src.powerlevel_max >= 30000000)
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

					src.powerlevel *= 54
					src.ki *= 49
					src.strength *= 50
					src.defence *= 45

					src.speed = 1.0

					src.overlays += small_blue_elec
					src.underlays -= aura
					src.underlays += ssj_aura
					spawn(25) src.underlays -= ssj_aura
					view(6) << "<font color = white>[src.name] Explodes with evil as he transforms into a corrupted form "
					src.icon_state = ""
					src.icon = 'dark angel - form 1.dmi'
					new/obj/techs/Overlays/Crater_Center(src.loc)
					src.form_1 = 1
					src.frozen = 0
					src.doing = 0
					src.safe = 0
					return
			else
				if(!src.form_4)
					if(src.powerlevel_max >= 30000000)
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

						src.powerlevel *= 59
						src.ki *= 64
						src.strength *= 54
						src.defence *= 56

						src.speed = 1.0

						src.overlays += small_blue_elec
						src.underlays -= aura
						src.underlays += ssj_aura
						spawn(25) src.underlays -= ssj_aura
						view(6) << "<font color = white>[src.name] Concentrates his negative energy as he pushes him self to his limit as he Forms 110% Corruption Form!"
						src.icon_state = ""
						src.icon = 'dark angel - form 1.dmi'
						new/obj/techs/Overlays/Crater_Center(src.loc)
						src.form_1 = 1
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						return
				else
					if(!src.form_5)
						if(src.powerlevel_max >= 30000000)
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

							src.powerlevel *= 74
							src.ki *= 69
							src.strength *= 78
							src.defence *= 73

							src.speed = 0.4

							src.overlays += small_blue_elec
							src.underlays -= aura
							src.underlays += ssj_aura
							spawn(25) src.underlays -= ssj_aura
							view(6) << "<font color = white>[src.name] Skin begins too rot as he loses all sense of humanity and becomes one with Satan himself.Final Form Satanic Angel"
							src.icon_state = ""
							src.icon = 'dark angel - form 1.dmi'
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.form_1 = 1
							src.frozen = 0
							src.doing = 0
							src.safe = 0
							return