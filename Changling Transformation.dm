mob/proc/Changling_Trans()
	var/trans_time = 50

	if(src.upkeep == 5)
		trans_time = 5

	if(src.doing)
		return
	if(src.KO)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 150000)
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

				src.powerlevel *= 20
				src.ki *= 20
				src.strength *= 20
				src.defence *= 20

				src.speed = 3.8

				view(6) << "<font color = #800080>[src.name]'s power surges as they morph into their Second Form!"
				src.icon_state = ""
				src.icon = 'Changling - Form 2.dmi'
				new/obj/techs/Overlays/Crater_Small(src.loc)

				src.form_1 = 1
				src.frozen = 0
				src.doing = 0
				src.safe = 0
				src.FORM1_EXP()
				src.underlays -= aura
				src.underlays += aura_ultimate
				src.overlays += new /obj/Overlays/AuraTop
				spawn(25) src.underlays -= aura_ultimate
				spawn(25) src.overlays -= new /obj/Overlays/AuraTop
				return
		else
			if(!src.form_2)
				if(src.powerlevel_max >= 350000)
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
					src.powerlevel *= 30
					src.ki *= 30
					src.strength *= 30
					src.defence *= 30

					src.speed = 3

					view(6) << "<font color = #800080>[src.name]'s power surges as they morph into their Third Form!"
					src.icon_state = ""
					src.icon = 'Changling - Form 3.dmi'
					new/obj/techs/Overlays/Crater_Small(src.loc)

					src.form_2 = 1
					src.frozen = 0
					src.doing = 0
					src.safe = 0
					src.underlays -= aura
					src.underlays += aura_ultimate
					src.overlays += new /obj/Overlays/AuraTop
					spawn(25) src.underlays -= aura_ultimate
					spawn(25) src.overlays -= new /obj/Overlays/AuraTop
					return
			else
				if(!src.form_3)
					if(src.powerlevel_max >= 750000)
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
						src.powerlevel *= 40
						src.ki *= 40
						src.strength *= 40
						src.defence *= 40

						src.speed = 2.5

						src.overlays += small_purple_elec

						view(6) << "<font color = #800080>[src.name]'s power surges as they morph into their Forth Form!"
						src.icon_state = ""
						src.icon = 'Changling - Form 4.dmi'
						new/obj/techs/Overlays/Crater_Small(src.loc)
						src.form_3 = 1
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						src.underlays -= aura
						src.underlays += aura_ultimate
						src.overlays += new /obj/Overlays/AuraTop
						spawn(25) src.underlays -= aura_ultimate
						spawn(25) src.overlays -= new /obj/Overlays/AuraTop
						return
				else
					if(!src.form_4)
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

							src.powerlevel *= 50
							src.ki *= 50
							src.strength *= 50
							src.defence *= 50

							src.speed = 1.8

							src.overlays -= small_purple_elec
							src.overlays += big_purple_elec

							view(6) << "<font color = #800080>[src.name]'s power surges as they morph into their 100% Power Form!"
							src.icon_state = ""
							src.icon = 'Changling - Form 5.dmi'
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.form_4 = 1
							src.frozen = 0
							src.doing = 0
							src.safe = 0
							src.underlays -= aura
							src.underlays += aura_ultimate
							src.overlays += new /obj/Overlays/AuraTop
							spawn(25) src.underlays -= aura_ultimate
							spawn(25) src.overlays -= new /obj/Overlays/AuraTop
							return
					else
						if(!src.form_5)
							if(!src.metal_converted)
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

									src.powerlevel *= 60
									src.ki *= 60
									src.strength *= 60
									src.defence *= 60

									src.speed = 1.8

									view(6) << "<font color = #800080>[src.name]'s power surges as they morph into their fifth Form!"
									src.icon_state = ""
									src.icon = 'Changling - Form 7.dmi'
									new/obj/techs/Overlays/Crater_Center(src.loc)
									src.form_5 = 1
									src.frozen = 0
									src.doing = 0
									src.safe = 0
									src.underlays -= aura
									src.underlays += aura_ultimate
									src.overlays += new /obj/Overlays/AuraTop
									spawn(25) src.underlays -= aura_ultimate
									spawn(25) src.overlays -= new /obj/Overlays/AuraTop
									src.overlays += big_purple_elec
									return
						else
							if(!src.form_6)
								if(!src.metal_converted)
									if(src.powerlevel_max >= 10000000)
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

										src.powerlevel *= 70
										src.ki *= 70
										src.strength *= 70
										src.defence *= 70

										src.speed = 1.8


										view(6) << "<font color = #800080>[src.name]'s power surges as they control all the negative energy around them as they tranform into their Final Form!"
										src.icon_state = ""
										src.icon = 'Changling - Form 8.dmi'
										new/obj/techs/Overlays/Crater_Center(src.loc)
										src.form_6 = 1
										src.frozen = 0
										src.doing = 0
										src.safe = 0
										src.underlays -= aura
										src.underlays += aura_ultimate
										src.overlays += new /obj/Overlays/AuraTop
										spawn(25) src.underlays -= aura_ultimate
										spawn(25) src.overlays -= new /obj/Overlays/AuraTop
										src.overlays -= big_purple_elec
										src.overlays -= big_red_elec
										return
							else
								if(!src.form_7)
									if(!src.metal_converted)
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

											src.powerlevel *= 90
											src.ki *= 90
											src.strength *= 90
											src.defence *= 90

											src.speed = 1.9

											view(6) << "<font color = #800080>[src.name]'s power surges as they control all the negative energy around them as they tranform into their Ultimate Final Form!"
											src.icon_state = ""
											src.icon = 'Changling - Form 8.dmi'
											new/obj/techs/Overlays/Crater_Center(src.loc)
											src.form_7 = 1
											src.frozen = 0
											src.doing = 0
											src.safe = 0
											src.underlays -= aura
											src.underlays += aura_ultimate
											src.overlays += new /obj/Overlays/AuraTop
											spawn(25) src.underlays -= aura_ultimate
											spawn(25) src.overlays -= new /obj/Overlays/AuraTop
											src.overlays -= big_purple_elec
											src.overlays += big_red_elec
											return
								else
									if(!src.form_8)
										if(!src.metal_converted)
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
												src.strength *= 100
												src.defence *= 100

												src.speed = 0.9

												view(6) << "<font color = #800080>[src.name]'s power surges as they control all the negative energy around them as they tranform into their Super Final Form!"
												src.icon_state = ""
												src.icon = 'ChanglingForm7.dmi'
												new/obj/techs/Overlays/Crater_Center(src.loc)
												src.form_8 = 1
												src.frozen = 0
												src.doing = 0
												src.safe = 0
												src.underlays -= aura
												src.underlays += aura_ultimate
												src.overlays += new /obj/Overlays/AuraTop
												spawn(25) src.underlays -= aura_ultimate
												spawn(25) src.overlays -= new /obj/Overlays/AuraTop
												src.overlays -= big_purple_elec
												src.overlays += big_red_elec
												return









