mob/proc/Dragon_Trans()
	var/trans_time = 50

	if(src.upkeep == 5)
		trans_time = 5

	if(src.doing)
		return
	if(src.KO)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 100000)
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

				src.powerlevel *= 13
				src.ki *= 10
				src.strength *= 9
				src.defence *= 8

				src.speed = 3.8

				view(6) << "<font color = blue>[src.name]'s power surges as they morph into their Second Form!"
				src.icon_state = ""
				src.icon = 'Dragon Rage 2.dmi'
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
		else
			if(!src.form_2)
				if(src.powerlevel_max >= 250000)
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
					src.powerlevel *= 28
					src.ki *= 25
					src.strength *= 24
					src.defence *= 23

					src.speed = 3

					view(6) << "<font color = blue>[src.name]'s power surges as they morph into their Third Form!"
					src.icon_state = ""
					src.icon = 'Dragon Rage 3.dmi'
					new/obj/techs/Overlays/Crater_Small(src.loc)
					src.underlays -= aura
					src.underlays += ssj_aura
					spawn(25) src.underlays -= ssj_aura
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
						sleep(trans_time)

						src.powerlevel = src.powerlevel_max
						src.ki = src.ki_max
						src.strength = src.strength_max
						src.defence = src.defence_max

						src.powerlevel = src.powerlevel_max
						src.powerlevel *= 33
						src.ki *= 30
						src.strength *= 39
						src.defence *= 38


						src.speed = 2.5

						src.overlays += small_purple_elec
						src.underlays -= aura
						src.underlays += ssj_aura
						spawn(25) src.underlays -= ssj_aura
						view(6) << "<font color = #blue>[src.name]'s power surges as they morph into their Forth Form!"
						src.icon_state = ""
						src.icon = 'Dragon Rage 4.dmi'
						new/obj/techs/Overlays/Crater_Small(src.loc)
						src.form_3 = 1
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						return
				else
					if(!src.form_4)
						if(src.powerlevel_max >= 1750000)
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

							src.powerlevel *= 58
							src.ki *= 55
							src.strength *= 54
							src.defence *= 53

							src.speed = 1.8

							src.overlays -= small_purple_elec
							src.overlays += big_purple_elec
							src.underlays -= aura
							src.underlays += ssj_aura
							spawn(25) src.underlays -= ssj_aura
							view(6) << "<font color = blue>[src.name]'s power surges as they morph into their 100% Power Form!"
							src.icon_state = ""
							src.icon = 'Dragon Rage 5.dmi'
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
								sleep(trans_time)

								src.powerlevel = src.powerlevel_max
								src.ki = src.ki_max
								src.strength = src.strength_max
								src.defence = src.defence_max

								src.powerlevel *= 73
								src.ki *= 70
								src.strength *= 79
								src.defence *= 78

								src.speed = 1.8

								src.underlays -= aura
								src.underlays += ssj_aura
								spawn(25) src.underlays -= ssj_aura
								view(6) << "font color =blue>[src.name]'s power surges as they morph into their fifth Form!"
								src.icon_state = ""
								src.icon = 'Dragon Rage 6.dmi'
								new/obj/techs/Overlays/Crater_Center(src.loc)
								src.form_5 = 1
								src.frozen = 0
								src.doing = 0
								src.safe = 0


								src.overlays += big_purple_elec
								return
						else
							if(!src.form_6)
								if(src.powerlevel_max >= 7500000)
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

									src.powerlevel *= 93
									src.ki *= 90
									src.strength *= 99
									src.defence *= 98

									src.speed = 1.9

									src.underlays -= aura
									src.underlays += ssj_aura
									spawn(25) src.underlays -= ssj_aura
									view(6) << "<font color = blue>[src.name]'s power surges as they control all the negative energy around them as they tranform into their Final Form!"
									src.icon_state = ""
									src.icon = 'Dragon Rage 7.dmi'
									new/obj/techs/Overlays/Crater_Center(src.loc)
									src.form_6 = 1
									src.frozen = 0
									src.doing = 0
									src.safe = 0
									src.overlays -= big_purple_elec
									src.overlays -= big_red_elec
									return
							else
								if(!src.form_7)
									if(src.powerlevel_max >= 20000000)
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

										src.powerlevel *= 100
										src.ki *= 100
										src.strength *= 105
										src.defence *= 104

										src.speed = 2

										src.underlays -= aura
										src.underlays += ssj_aura
										spawn(25) src.underlays -= ssj_aura
										view(6) << "<font color = blue>[src.name]'s thought he came to his Final Form but he is not even half to his Final Form!"
										src.icon_state = ""
										src.icon = 'DragonForm1.dmi'
										new/obj/techs/Overlays/Crater_Center(src.loc)
										src.form_7 = 1
										src.frozen = 0
										src.doing = 0
										src.safe = 0
										src.overlays -= big_purple_elec
										src.overlays -= big_red_elec
										return
								else
									if(!src.form_8)
										if(src.powerlevel_max >= 30000000)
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

											src.powerlevel *= 110
											src.ki *= 110
											src.strength *= 115
											src.defence *= 114

											src.speed = 2.3

											src.underlays -= aura
											src.underlays += ssj_aura
											spawn(25) src.underlays -= ssj_aura
											view(6) << "<font color = blue>[src.name] powers up to there full limit!"
											src.icon_state = ""
											src.icon = 'DragonForm2.dmi'
											new/obj/techs/Overlays/Crater_Center(src.loc)
											src.form_8 = 1
											src.frozen = 0
											src.doing = 0
											src.safe = 0
											src.overlays -= big_purple_elec
											src.overlays -= big_red_elec
											return