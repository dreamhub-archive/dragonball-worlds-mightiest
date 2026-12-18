mob/proc/Legendary_Saiyan_Trans()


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

				src.powerlevel *= 27
				src.ki *= 20
				src.strength *= 27
				src.defence *= 27

				src.speed = 3.8

				src.overlays += small_blue_elec
				src.underlays -= aura
				src.underlays += aura_ultimate
				src.overlays += new /obj/Overlays/AuraTop
				spawn(25) src.underlays -= aura_ultimate
				spawn(25) src.overlays -= new /obj/Overlays/AuraTop
				view(6) << "<font color = pink>[src.name] transforms into there Enraged Form!"
				src.icon_state = ""
				src.icon = 'Brolly4.dmi'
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

					src.powerlevel *= 40
					src.ki *= 43
					src.strength *= 40
					src.defence *= 40

					src.speed = 3.0

					src.overlays += small_blue_elec
					src.underlays -= aura
					src.underlays += aura_ultimate
					src.overlays += new /obj/Overlays/AuraTop
					spawn(25) src.underlays -= aura_ultimate
					spawn(25) src.overlays -= new /obj/Overlays/AuraTop
					view(6) << "<font color = red>[src.name] transforms into there Second Enraged Form!"
					src.icon_state = ""
					src.icon = 'Brolly3.dmi'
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

						src.powerlevel *= 53
						src.ki *= 56
						src.strength *= 53
						src.defence *= 53

						src.speed = 2.5

						src.overlays += small_blue_elec
						src.underlays -= aura
						src.underlays += aura_ultimate
						src.overlays += new /obj/Overlays/AuraTop
						spawn(25) src.underlays -= aura_ultimate
						spawn(25) src.overlays -= new /obj/Overlays/AuraTop
						view(6) << "<font color = blue>[src.name] transforms into there Third Enraged Form!"
						src.icon_state = ""
						src.icon = 'Brolly2.dmi'
						new/obj/techs/Overlays/Crater_Small(src.loc)
						src.form_3 = 1
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						return
				else
					if(!src.form_4)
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

							src.powerlevel *= 76
							src.ki *= 79
							src.strength *= 76
							src.defence *= 76

							src.speed = 1.5

							src.overlays += small_blue_elec
							src.underlays -= aura
							src.underlays += aura_ultimate
							src.overlays += new /obj/Overlays/AuraTop
							spawn(25) src.underlays -= aura_ultimate
							spawn(25) src.overlays -= new /obj/Overlays/AuraTop
							view(6) << "<font color = yellow>[src.name] transforms into a super saiyan!"
							src.icon_state = ""
							src.icon = 'Brolly1.dmi'
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.form_4 = 1
							src.frozen = 0
							src.doing = 0
							src.safe = 0
							return

					else
						if(!src.form_5)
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

								src.powerlevel *= 99
								src.ki *= 91
								src.strength *= 99
								src.defence *= 99

								src.speed = 0.5

								src.overlays += small_blue_elec
								src.underlays -= aura
								src.underlays += aura_ultimate
								src.overlays += new /obj/Overlays/AuraTop
								spawn(25) src.underlays -= aura_ultimate
								spawn(25) src.overlays -= new /obj/Overlays/AuraTop
								view(6) << "<font color = green>[src.name] absorbs all his anger as he transforms into a LEGENDARY SUPER SAIYAN!!!!"
								src.icon_state = ""
								src.icon = 'Brolly.dmi'
								new/obj/techs/Overlays/Crater_Center(src.loc)
								src.form_5 = 1
								src.frozen = 0
								src.doing = 0
								src.safe = 0
								return