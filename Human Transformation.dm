mob/proc/Human_Trans()
	var/trans_time = 50


	if(src.doing)
		return
	if(src.KO)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 100000)
				src.doing = 1
				src.icon_state = "enrage"
				src.frozen = 1
				Quake_Effect(src,duration=50,strength=1)
				sleep(trans_time)

				src.powerlevel = src.powerlevel_max
				src.ki = src.ki_max
				src.strength = src.strength_max
				src.defence = src.defence_max

				src.powerlevel *= 12
				src.ki *= 8
				src.strength *= 10
				src.defence *= 10

				src.speed = 3.8

				view(6) << "<font color = #EB7F00>[src.name] explodes in rage as they Transform in High Tension!"
				src.icon_state = ""
				new/obj/techs/Overlays/Crater_Small(src.loc)
				src.form_1 = 1
				src.frozen = 0
				src.doing = 0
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
					src.doing = 1
					src.icon_state = "enrage"
					src.frozen = 1
					Quake_Effect(src,duration=50,strength=1)
					sleep(trans_time)

					src.powerlevel = src.powerlevel_max
					src.ki = src.ki_max
					src.strength = src.strength_max
					src.defence = src.defence_max

					src.powerlevel *= 23
					src.ki *= 23
					src.strength *= 23
					src.defence *= 23

					src.speed = 3.2
					src.overlays += src.small_blue_elec

					view(6) << "<font color = #EB7F00>[src.name] explodes in rage as they Transform into Super High Tension!"
					src.icon_state = ""
					new/obj/techs/Overlays/Crater_Small(src.loc)

					src.form_2 = 1
					src.frozen = 0
					src.doing = 0
					src.underlays -= aura
					src.underlays += aura_ultimate
					src.overlays += new /obj/Overlays/AuraTop
					spawn(25) src.underlays -= aura_ultimate
					spawn(25) src.overlays -= new /obj/Overlays/AuraTop
					return
			else
				if(!src.form_3)
					if(src.powerlevel_max >= 650000)
						src.doing = 1
						src.icon_state = "enrage"
						src.frozen = 1
						Quake_Effect(src,duration=50,strength=1)
						sleep(trans_time)

						src.powerlevel = src.powerlevel_max
						src.ki = src.ki_max
						src.strength = src.strength_max
						src.defence = src.defence_max

						src.powerlevel *= 35
						src.ki *= 35
						src.strength *= 35
						src.defence *= 35

						src.speed = 2.8
						src.overlays -= src.small_blue_elec
						src.overlays += src.big_blue_elec

						view(6) << "<font color = #EB7F00>[src.name] explodes in rage as they enter a state of Advanced Focus!"
						src.icon_state = ""
						src.USSJ_Apply()
						new/obj/techs/Overlays/Crater_Small(src.loc)

						src.form_3 = 1
						src.frozen = 0
						src.doing = 0
						src.underlays -= aura
						src.underlays += aura_ultimate
						src.overlays += new /obj/Overlays/AuraTop
						spawn(25) src.underlays -= aura_ultimate
						spawn(25) src.overlays -= new /obj/Overlays/AuraTop
						return
				else
					if(!src.form_4)
						if(src.powerlevel_max >= 1500000)

							src.doing = 1
							src.icon_state = "enrage"
							src.frozen = 1
							Quake_Effect(src,duration=50,strength=1)
							sleep(trans_time)

							src.powerlevel = src.powerlevel_max
							src.ki = src.ki_max
							src.strength = src.strength_max
							src.defence = src.defence_max

							src.powerlevel *= 45
							src.ki *= 45
							src.strength *= 45
							src.defence *= 45

							src.speed = 2.2
							src.overlays -= src.big_blue_elec
							src.overlays += src.ely_blue_elec

							view(6) << "<font color = #CCCCCC>[src.name] explodes in rage as their hair spikes up and unlock their full Potential!"
							src.icon_state = ""
							src.Skin_Apply()
							src.SH_Hair_Apply()
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.form_4 = 1
							src.frozen = 0
							src.doing = 0
							src.underlays -= aura
							src.underlays += aura_ultimate
							src.overlays += new /obj/Overlays/AuraTop
							spawn(25) src.underlays -= aura_ultimate
							spawn(25) src.overlays -= new /obj/Overlays/AuraTop
							return

					else
						if(!src.form_5)
							if(src.powerlevel_max >= 4900000)

								src.doing = 1
								src.icon_state = "enrage"
								src.frozen = 1
								Quake_Effect(src,duration=50,strength=1)
								sleep(trans_time)

								src.powerlevel = src.powerlevel_max
								src.ki = src.ki_max
								src.strength = src.strength_max
								src.defence = src.defence_max

								src.powerlevel *= 52
								src.ki *= 52
								src.strength *= 52
								src.defence *= 52

								src.overlays -= src.ely_blue_elec
								src.overlays += src.ely_red_elec
								src.speed = 1.7

								view(6) << "<font color = red>[src.name] explodes in rage as their hair spikes up and turns red!"
								src.icon_state = ""
								new/obj/techs/Overlays/Crater_Center(src.loc)
								src.SH2_Hair_Apply()
								src.underlays += sh2_aura
								spawn(25) src.underlays -= sh2_aura

								src.form_5 = 1
								src.frozen = 0
								src.doing = 0
								return
						else
							if(!src.form_6)
								if(src.powerlevel_max >= 10000000)

									src.doing = 1
									src.icon_state = "enrage"
									src.frozen = 1
									Quake_Effect(src,duration=50,strength=1)
									sleep(trans_time)

									src.powerlevel = src.powerlevel_max
									src.ki = src.ki_max
									src.strength = src.strength_max
									src.defence = src.defence_max

									if(src.hair == "Goku")
										src.overlays -= src.goku_hair
										src.overlays -= src.goku_hair
										src.overlays -= src.goku_hair_sh
										src.overlays -= src.goku_hair_sh2
									if(src.hair == "Adult Gohan")
										src.overlays -= src.gohan_adult_hair
										src.overlays -= src.gohan_adult_hair
										src.overlays -= src.gohan_adult_hair_sh
										src.overlays -= src.gohan_adult_hair_sh2
									if(src.hair == "Teen Gohan")
										src.overlays -= src.gohan_teen_hair
										src.overlays -= src.gohan_teen_hair
										src.overlays -= src.gohan_teen_hair_sh
										src.overlays -= src.gohan_teen_hair_sh2
									if(src.hair == "Future Gohan")
										src.overlays -= src.future_gohan_hair
										src.overlays -= src.future_gohan_hair
										src.overlays -= src.future_gohan_hair_sh
										src.overlays -= src.future_gohan_hair_sh2
									if(src.hair == "Vegeta")
										src.overlays -= src.vegeta_hair
										src.overlays -= src.vegeta_hair
										src.overlays -= src.vegeta_hair_sh
										src.overlays -= src.vegeta_hair_sh2
									if(src.hair == "Trunks Long")
										src.overlays -= src.trunks_long_hair
										src.overlays -= src.trunks_long_hair
										src.overlays -= src.trunks_long_hair_sh
										src.overlays -= src.trunks_long_hair_sh2
									if(src.hair == "Raditz")
										src.overlays -= src.raditz_hair
										src.overlays -= src.raditz_hair
										src.overlays -= src.raditz_hair
										src.overlays -= src.raditz_hair_sh2

									src.overlays += src.god_hair

									src.powerlevel *= 58
									src.ki *= 58
									src.strength *= 58
									src.defence *= 58

									src.overlays -= src.ely_blue_elec
									src.overlays -= src.ely_red_elec
									src.overlays += src.mystic_elec
									src.speed = 1.7

									view(6) << "<font color = red>[src.name] explodes in rage as their hair spikes up and turns white!"
									src.icon_state = ""
									new/obj/techs/Overlays/Crater_Center(src.loc)
									src.underlays += sh2_aura
									spawn(25) src.underlays -= sh2_aura

									src.form_6 = 1
									src.frozen = 0
									src.doing = 0
									return
							else
								if(!src.form_7)
									if(src.powerlevel_max >= 20000000)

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

										src.overlays += src.ely_blue_elec
										src.overlays -= src.ely_red_elec
										src.overlays -= src.mystic_elec

										src.underlays += aura_ultimate
										src.overlays += new /obj/Overlays/AuraTop
										spawn(25) src.underlays -= aura_ultimate
										spawn(25) src.overlays -= new /obj/Overlays/AuraTop
										src.speed = 1.7

										view(6) << "<font color = red>[src.name] explodes in rage as they become one with god!"
										src.icon_state = ""
										new/obj/techs/Overlays/Crater_Center(src.loc)

										src.form_7 = 1
										src.frozen = 0
										src.doing = 0
										return
								else
									if(!src.form_8)
										if(src.powerlevel_max >= 30000000)

											src.doing = 1
											src.icon_state = "enrage"
											src.frozen = 1
											Quake_Effect(src,duration=50,strength=1)
											sleep(trans_time)

											src.powerlevel = src.powerlevel_max
											src.ki = src.ki_max
											src.strength = src.strength_max
											src.defence = src.defence_max

											src.powerlevel *= 63
											src.ki *= 63
											src.strength *= 63
											src.defence *= 63

											src.overlays += src.ely_blue_elec
											src.overlays -= src.ely_red_elec
											src.overlays -= src.mystic_elec
											src.speed = 1.7

											view(6) << "<font color = red>[src.name] explodes in rage as they becomes a elder God!"
											src.icon_state = ""
											new/obj/techs/Overlays/Crater_Center(src.loc)

											src.form_8 = 1
											src.frozen = 0
											src.doing = 0
											src.underlays -= aura
											src.underlays += aura_ultimate
											src.overlays += new /obj/Overlays/AuraTop
											spawn(25) src.underlays -= aura_ultimate
											spawn(25) src.overlays -= new /obj/Overlays/AuraTop
											return
									else
										if(!src.form_9)
											if(src.powerlevel_max >= 40000000)

												src.doing = 1
												src.icon_state = "enrage"
												src.frozen = 1
												Quake_Effect(src,duration=50,strength=1)
												sleep(trans_time)

												src.powerlevel = src.powerlevel_max
												src.ki = src.ki_max
												src.strength = src.strength_max
												src.defence = src.defence_max

												src.powerlevel *= 67
												src.ki *= 67
												src.strength *= 67
												src.defence *= 67

												src.overlays += src.ely_blue_elec
												src.overlays -= src.ely_red_elec
												src.overlays -= src.mystic_elec
												src.speed = 1.7

												view(6) << "<font color = red>[src.name] Gets stronger as becomes a Younger God!"
												src.icon_state = ""
												new/obj/techs/Overlays/Crater_Center(src.loc)

												src.form_9 = 1
												src.frozen = 0
												src.doing = 0
												src.underlays -= aura
												src.underlays += aura_ultimate
												src.overlays += new /obj/Overlays/AuraTop
												spawn(25) src.underlays -= aura_ultimate
												spawn(25) src.overlays -= new /obj/Overlays/AuraTop
												return
										else
											if(!src.form_10)
												if(src.powerlevel_max >= 6000000000)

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

													src.overlays += src.ely_blue_elec
													src.overlays -= src.ely_red_elec
													src.overlays -= src.mystic_elec
													src.speed = 1.7
													src.underlays += aura_ultimate
													src.overlays += new /obj/Overlays/AuraTop
													spawn(25) src.underlays -= aura_ultimate
													spawn(25) src.overlays -= new /obj/Overlays/AuraTop
													view(6) << "<font color = red>[src.name] almost undefeatable as he become human student!"
													src.icon_state = ""
													new/obj/techs/Overlays/Crater_Center(src.loc)

													src.form_10 = 1
													src.frozen = 0
													src.doing = 0
													return
											else
												if(!src.form_11)
													if(src.powerlevel_max >= 10000000000)

														src.doing = 1
														src.icon_state = "enrage"
														src.frozen = 1
														Quake_Effect(src,duration=50,strength=1)
														sleep(trans_time)

														src.powerlevel = src.powerlevel_max
														src.ki = src.ki_max
														src.strength = src.strength_max
														src.defence = src.defence_max

														src.powerlevel *= 80
														src.ki *= 80
														src.strength *= 80
														src.defence *= 80

														src.overlays += src.ely_blue_elec
														src.overlays -= src.ely_red_elec
														src.overlays -= src.mystic_elec
														src.speed = 1.7

														view(6) << "<font color = red>[src.name] almost undefeatable as he become human Master!"
														src.icon_state = ""
														new/obj/techs/Overlays/Crater_Center(src.loc)

														src.form_11 = 1
														src.frozen = 0
														src.doing = 0
														src.underlays -= aura
														src.underlays += aura_ultimate
														src.overlays += new /obj/Overlays/AuraTop
														spawn(25) src.underlays -= aura_ultimate
														spawn(25) src.overlays -= new /obj/Overlays/AuraTop
														return












