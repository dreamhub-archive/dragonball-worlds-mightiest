mob/proc/Female_Kai_Trans()


	if(src.doing)
		return
	if(src.KO)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 85000)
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

				src.powerlevel *= 7
				src.ki *= 10
				src.strength *= 7
				src.defence *= 7

				src.speed = 3.0

				src.overlays += small_blue_elec
				src.underlays -= aura
				src.underlays += ssj_aura
				spawn(25) src.underlays -= ssj_aura
				view(6) << "<font color = green>[src.name] trandforms into her King Kai Form!"
				src.icon_state = ""
				src.icon = 'female-kai form 2.dmi'
				new/obj/techs/Overlays/Crater_Small(src.loc)
				src.form_1 = 1
				src.frozen = 0
				src.doing = 0
				src.safe = 0
				return
		else
			if(!src.form_2)
				if(src.powerlevel_max >= 250000)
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

					src.powerlevel *= 17
					src.ki *= 17
					src.strength *= 17
					src.defence *= 17

					src.speed = 2.5

					src.overlays += small_blue_elec
					src.underlays -= aura
					src.underlays += ssj_aura
					spawn(25) src.underlays -= ssj_aura
					view(6) << "<font color = green>[src.name] transforms into her Supreme Kai Form!"
					src.icon_state = ""
					src.icon = 'female-kai form 3.dmi'
					new/obj/techs/Overlays/Crater_Small(src.loc)
					src.form_2 = 1
					src.frozen = 0
					src.doing = 0
					src.safe = 0
					return
			else
				if(!src.form_3)
					if(src.powerlevel_max >= 500000)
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

						src.powerlevel *= 38
						src.ki *= 20
						src.strength *= 29
						src.defence *= 21

						src.speed = 2.0

						src.overlays += small_blue_elec
						src.underlays -= aura
						src.underlays += ssj_aura
						spawn(25) src.underlays -= ssj_aura
						view(6) << "<font color = green>[src.name] transforms into her Elder kai Form!"
						src.icon_state = ""
						src.icon = 'female-kai form 4.dmi'
						new/obj/techs/Overlays/Crater_Small(src.loc)
						src.form_3 = 1
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						return
				else
					if(!src.form_4)
						if(src.powerlevel_max >= 1500000)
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

							src.powerlevel *= 40
							src.ki *= 30
							src.strength *= 34
							src.defence *= 29

							src.speed = 1.5

							src.overlays += small_blue_elec
							src.underlays -= aura
							src.underlays += ssj_aura
							spawn(25) src.underlays -= ssj_aura
							view(6) << "<font color = yellow>[src.name] transforms into her Grand Kai Form!"
							src.icon_state = ""
							src.icon = 'female-kai form 5.dmi'
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.form_4 = 1
							src.frozen = 0
							src.doing = 0
							src.safe = 0
							return

					else
						if(!src.form_5)
							if(src.powerlevel_max >= 5000000)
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

								src.powerlevel *= 95
								src.ki *= 90
								src.strength *= 97
								src.defence *= 92

								src.speed = 0.5

								src.overlays += small_blue_elec
								src.underlays -= aura
								src.underlays += ssj_aura
								spawn(25) src.underlays -= ssj_aura
								view(6) << "<font color = green>[src.name] transforms into her Ultimate Kai Form!"
								src.icon_state = ""
								src.icon = 'female-kai form 6.dmi'
								new/obj/techs/Overlays/Crater_Center(src.loc)
								src.form_5 = 1
								src.frozen = 0
								src.doing = 0
								src.safe = 0
								return