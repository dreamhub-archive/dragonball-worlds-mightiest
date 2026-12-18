mob/var/form_1 = 0
mob/var/form_2 = 0
mob/var/form_3 = 0
mob/var/form_4 = 0
mob/var/form_5 = 0
mob/var/form_6 = 0
mob/var/form_7 = 0
mob/var/form_8 = 0
mob/var/form_9 = 0
mob/var/form_10 = 0
mob/var/form_11 = 0
mob/var/form_12 = 0
mob/var/form_13 = 0
mob/var/form_14 = 0
mob/var/form_15 = 0
mob/var/form_16 = 0
mob/var/form_17 = 0
mob/var/form_18 = 0
mob/var/ascended_ssj = 0
mob/var/gone_ssj2 = 0


mob/proc/Saiyan_Trans()
	var/trans_time = 30


	if(src.doing)
		return
	if(src.KO)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 10000000)
				if(!src.ascended_ssj)
					src.aura_on = 0

					src.doing = 1
					src.icon_state = "enrage"
					src.frozen = 1
					Quake_Effect(src,duration=30,strength=1)
					sleep(trans_time)

					src.powerlevel = src.powerlevel_max
					src.ki = src.ki_max
					src.strength = src.strength_max
					src.defence = src.defence_max
					src.powerlevel *= 6
					src.ki *= 6
					src.strength *= 6
					src.defence *= 6

					src.speed = 3

					src.overlays -= src.goku_hair
					src.overlays -= src.gohan_adult_hair
					src.overlays -= src.gohan_teen_hair
					src.overlays -= src.future_gohan_hair
					src.overlays -= src.vegeta_hair
					src.overlays -= src.trunks_long_hair

					src.underlays -= ssj_aura
					src.underlays -= kaio_aura
					src.underlays -= sh2_aura
					src.underlays -= sn_aura
					src.underlays -= sa_aura
					src.underlays -= aura
					src.underlays += aura_ultimate
					src.overlays += new /obj/Overlays/AuraTop
					spawn(25) src.underlays -= aura_ultimate
					spawn(25) src.overlays -= new /obj/Overlays/AuraTop

					src.SSJ_Hair_Apply()
					spawn(5) src.SSJ_EXP()

					view(6) << "<font color = yellow>[src.name] screams in an Uncontrollable Rage as their Hair Spikes up and turns Gold!"
					src.icon_state = ""
					new/obj/techs/Overlays/Crater_Small(src.loc)

					src.form_1 = 1
					src.frozen = 0
					src.doing = 0
//					spawn(10) src.Transformation_Strain()
					return
				else
					src.doing = 1
					src.icon_state = "enrage"
					src.frozen = 1
					Quake_Effect(src,duration=30,strength=1)
					sleep(trans_time)

					src.powerlevel = src.powerlevel_max
					src.ki = src.ki_max
					src.strength = src.strength_max
					src.defence = src.defence_max

					if(src.hair == "Goku")
						src.overlays -= src.goku_hair
						src.overlays += src.goku_hair_assj
					if(src.hair == "Adult Gohan")
						src.overlays -= src.gohan_adult_hair
						src.overlays += src.gohan_adult_hair_assj
					if(src.hair == "Teen Gohan")
						src.overlays -= src.gohan_teen_hair
						src.overlays += src.gohan_teen_hair_assj
					if(src.hair == "Future Gohan")
						src.overlays -= src.future_gohan_hair
						src.overlays += src.future_gohan_hair_assj
					if(src.hair == "Vegeta")
						src.overlays -= src.vegeta_hair
						src.overlays += src.vegeta_hair_assj
					if(src.hair == "Trunks Long")
						src.overlays -= src.trunks_long_hair
						src.overlays += src.trunks_long_hair_assj

					src.underlays -= src.aura
					src.underlays += aura_ultimate
					src.overlays += new /obj/Overlays/AuraTop
					spawn(25) src.underlays -= aura_ultimate
					spawn(25) src.overlays -= new /obj/Overlays/AuraTop

					src.powerlevel *= 6
					src.ki *= 6
					src.strength *= 6
					src.defence *= 6

					src.speed = 2.8

					view(6) << "<I><font color = yellow>[src.name] screams in rage as their Hair Spikes up and turns Light Gold!</I>"
					src.icon_state = ""

					src.form_1 = 1
					src.frozen = 0
					src.doing = 0
					return
		else
			if(!src.form_2)
				if(src.powerlevel_max >= 20000000)
					src.doing = 1
					src.icon_state = "enrage"
					src.frozen = 1
					Quake_Effect(src,duration=30,strength=1)
					sleep(trans_time)

					src.powerlevel = src.powerlevel_max
					src.ki = src.ki_max
					src.strength = src.strength_max
					src.defence = src.defence_max

					if(src.hair == "Goku")
						src.overlays -= src.goku_hair_ssj
						src.overlays -= src.goku_hair_assj
						src.overlays += src.goku_hair_ussj
					if(src.hair == "Adult Gohan")
						src.overlays -= src.gohan_adult_hair_ssj
						src.overlays -= src.gohan_adult_hair_assj
						src.overlays += src.gohan_adult_hair_ussj
					if(src.hair == "Teen Gohan")
						src.overlays -= src.gohan_teen_hair_ssj
						src.overlays -= src.gohan_teen_hair_assj
						src.overlays += src.gohan_teen_hair_ussj
					if(src.hair == "Future Gohan")
						src.overlays -= src.future_gohan_hair_ssj
						src.overlays -= src.future_gohan_hair_assj
						src.overlays += src.future_gohan_hair_ussj
					if(src.hair == "Vegeta")
						src.overlays -= src.vegeta_hair_ssj
						src.overlays -= src.vegeta_hair_assj
						src.overlays += src.vegeta_hair_ussj
					if(src.hair == "Trunks Long")
						src.overlays -= src.trunks_long_hair_ssj
						src.overlays -= src.trunks_long_hair_assj
						src.overlays += src.trunks_long_hair_ussj

					src.underlays -= aura
					src.underlays += aura_ultimate
					src.overlays += new /obj/Overlays/AuraTop
					spawn(25) src.underlays -= aura_ultimate
					spawn(25) src.overlays -= new /obj/Overlays/AuraTop

					src.overlays += src.small_blue_elec

					src.powerlevel *= 13
					src.ki *= 13
					src.strength *= 13
					src.defence *= 13

					src.speed = 7

					view(6) << "<font color = yellow>[src.name]'s Muscles Bulge and their Hair Spikes up and turns Gold!"
					src.icon_state = ""
					src.USSJ_Apply()
					new/obj/techs/Overlays/Crater_Small(src.loc)

					src.form_2 = 1
					src.frozen = 0
					src.doing = 0
					return
			else
				if(!src.form_3)
					if(src.powerlevel_max >= 30000000)
						src.doing = 1
						src.icon_state = "enrage"
						src.frozen = 1
						Quake_Effect(src,duration=30,strength=1)
						sleep(trans_time)

						src.powerlevel = src.powerlevel_max
						src.ki = src.ki_max
						src.strength = src.strength_max
						src.defence = src.defence_max

						if(src.hair == "Goku")
							src.overlays -= src.goku_hair_ssj
							src.overlays += src.goku_hair_assj
							src.overlays -= src.goku_hair_ussj
						if(src.hair == "Adult Gohan")
							src.overlays -= src.gohan_adult_hair_ssj
							src.overlays += src.gohan_adult_hair_assj
							src.overlays -= src.gohan_adult_hair_ussj
						if(src.hair == "Teen Gohan")
							src.overlays -= src.gohan_teen_hair_ssj
							src.overlays += src.gohan_teen_hair_assj
							src.overlays -= src.gohan_teen_hair_ussj
						if(src.hair == "Future Gohan")
							src.overlays -= src.future_gohan_hair_ssj
							src.overlays += src.future_gohan_hair_assj
							src.overlays -= src.future_gohan_hair_ussj
						if(src.hair == "Vegeta")
							src.overlays -= src.vegeta_hair_ssj
							src.overlays += src.vegeta_hair_assj
							src.overlays -= src.vegeta_hair_ussj
						if(src.hair == "Trunks Long")
							src.overlays -= src.trunks_long_hair_ssj
							src.overlays += src.trunks_long_hair_assj
							src.overlays -= src.trunks_long_hair_ussj
						src.underlays -= aura
						src.underlays += aura_ultimate
						src.overlays += new /obj/Overlays/AuraTop
						spawn(25) src.underlays -= aura_ultimate
						spawn(25) src.overlays -= new /obj/Overlays/AuraTop

						src.overlays -= src.small_blue_elec
						src.overlays += src.big_blue_elec

						src.powerlevel *= 15
						src.ki *= 15
						src.strength *= 15
						src.defence *= 15

						src.speed = 2.3

						view(6) << "<font color = yellow>[src.name] screams in rage as their Hair Spikes up and Electricity sparks around them!"
						src.icon_state = ""
						src.Skin_Apply()
						new/obj/techs/Overlays/Crater_Small(src.loc)

						src.form_3 = 1
						src.frozen = 0
						src.doing = 0
						return
				else
					if(!src.form_4)
						if(src.powerlevel_max >= 40000000)
							src.doing = 1
							src.icon_state = "enrage"
							src.frozen = 1
							Quake_Effect(src,duration=30,strength=1)
							sleep(trans_time)

							src.powerlevel = src.powerlevel_max
							src.ki = src.ki_max
							src.strength = src.strength_max
							src.defence = src.defence_max

							src.overlays -= src.goku_hair_ssj
							src.overlays -= src.gohan_adult_hair_ssj
							src.overlays -= src.gohan_teen_hair_ssj
							src.overlays -= src.future_gohan_hair_ssj
							src.overlays -= src.raditz_hair_ssj
							src.overlays -= src.vegeta_hair_ssj
							src.overlays -= src.trunks_long_hair_ssj

							src.overlays -= src.goku_hair_assj
							src.overlays -= src.gohan_adult_hair_assj
							src.overlays -= src.gohan_teen_hair_assj
							src.overlays -= src.future_gohan_hair_assj
							src.overlays -= src.vegeta_hair_assj
							src.overlays -= src.trunks_long_hair_assj

							src.overlays -= src.goku_hair_ussj
							src.overlays -= src.gohan_adult_hair_ussj
							src.overlays -= src.gohan_teen_hair_ussj
							src.overlays -= src.future_gohan_hair_ussj
							src.overlays -= src.vegeta_hair_ussj
							src.overlays -= src.trunks_long_hair_ussj

							src.overlays += src.hair_ssj3

							src.underlays -= aura
							src.underlays += aura_ultimate
							src.overlays += new /obj/Overlays/AuraTop
							spawn(25) src.underlays -= aura_ultimate
							spawn(25) src.overlays -= new /obj/Overlays/AuraTop

							src.powerlevel *= 17
							src.ki *= 17
							src.strength *= 17
							src.defence *= 17

							src.speed = 1.5

							view(6) << "<font color = yellow>[src.name] screams as their hair flows over their Back and turns Gold!"
							src.icon_state = ""
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.form_4 = 1
							src.frozen = 0
							src.doing = 0
							return
					else
						if(!src.form_5)
							if(src.powerlevel_max >= 50000000)
								src.doing = 1
								src.icon_state = "enrage"
								src.frozen = 1
								Quake_Effect(src,duration=30,strength=1)
								sleep(trans_time)

								src.powerlevel = src.powerlevel_max
								src.ki = src.ki_max
								src.strength = src.strength_max
								src.defence = src.defence_max

								src.overlays -= src.goku_hair_ssj
								src.overlays -= src.gohan_adult_hair_ssj
								src.overlays -= src.gohan_teen_hair_ssj
								src.overlays -= src.future_gohan_hair_ssj
								src.overlays -= src.raditz_hair_ssj
								src.overlays -= src.vegeta_hair_ssj
								src.overlays -= src.trunks_long_hair_ssj

								src.overlays -= src.goku_hair_ussj
								src.overlays -= src.gohan_adult_hair_ussj
								src.overlays -= src.gohan_teen_hair_ussj
								src.overlays -= src.future_gohan_hair_ussj
								src.overlays -= src.vegeta_hair_ussj
								src.overlays -= src.trunks_long_hair_ussj

								src.overlays -= src.hair_ssj3
								src.overlays += src.hair_ssj4

								src.underlays -= aura
								src.underlays += aura_ultimate
								src.overlays += new /obj/Overlays/AuraTop
								spawn(25) src.underlays -= aura_ultimate
								spawn(25) src.overlays -= new /obj/Overlays/AuraTop

								src.overlays -= src.big_blue_elec
								src.overlays += src.big_red_elec

								src.powerlevel *= 19
								src.ki *= 19
								src.strength *= 19
								src.defence *= 19

								src.speed = 0.5

								view(6) << "<font color = yellow>[src.name]'s screams in rage as their hair turns Black as Red fur sprouts on their Chest!"
								if(src.dark)
									src.icon = 'Male - Dark SSJ 4.dmi'
									src.icon_state = ""
									new/obj/techs/Overlays/Crater_Center(src.loc)
									src.form_5 = 1
									src.frozen = 0
									src.doing = 0
									return
								else
									src.icon = 'Male - SSJ 4.dmi'
									src.icon_state = ""
									new/obj/techs/Overlays/Crater_Center(src.loc)
									src.form_5 = 1
									src.frozen = 0
									src.doing = 0
									return

						else
							if(!src.form_6)
								if(src.powerlevel_max >= 60000000)
									src.doing = 1
									src.icon_state = "enrage"
									src.frozen = 1
									Quake_Effect(src,duration=30,strength=1)
									sleep(trans_time)

									src.powerlevel = src.powerlevel_max
									src.ki = src.ki_max
									src.strength = src.strength_max
									src.defence = src.defence_max

									src.overlays -= src.goku_hair_ssj
									src.overlays -= src.gohan_adult_hair_ssj
									src.overlays -= src.gohan_teen_hair_ssj
									src.overlays -= src.future_gohan_hair_ssj
									src.overlays -= src.raditz_hair_ssj
									src.overlays -= src.vegeta_hair_ssj
									src.overlays -= src.trunks_long_hair_ssj

									src.overlays -= src.goku_hair_ussj
									src.overlays -= src.gohan_adult_hair_ussj
									src.overlays -= src.gohan_teen_hair_ussj
									src.overlays -= src.future_gohan_hair_ussj
									src.overlays -= src.vegeta_hair_ussj
									src.overlays -= src.trunks_long_hair_ussj

									src.overlays -= src.hair_ssj4
									src.overlays += src.hair_ssj5



									src.underlays -= aura
									src.underlays += aura_ultimate
									src.overlays += new /obj/Overlays/AuraTop
									spawn(25) src.underlays -= aura_ultimate
									spawn(25) src.overlays -= new /obj/Overlays/AuraTop

									src.overlays -= src.big_blue_elec
									src.overlays -= src.big_red_elec
									src.overlays += src.mystic_elec

									src.powerlevel *= 20
									src.ki *= 20
									src.strength *= 20
									src.defence *= 20

									src.speed = 0.3

									view(6) << "<font color = yellow>[src.name] screams as rage takes over their minds and their hair turns white!"
									if(src.dark)
										src.icon = 'Dark SSJ 5.dmi'
										src.icon_state = ""
										new/obj/techs/Overlays/Crater_Center(src.loc)
										src.form_6 = 1
										src.frozen = 0
										src.doing = 0
										return
									else
										src.icon = 'Male - SSJ 5.dmi'
										src.icon_state = ""
										new/obj/techs/Overlays/Crater_Center(src.loc)
										src.form_6 = 1
										src.frozen = 0
										src.doing = 0
										return
							else
								if(!src.form_7)
									if(src.powerlevel_max >= 70000000)
										src.doing = 1
										src.icon_state = "enrage"
										src.frozen = 1
										Quake_Effect(src,duration=30,strength=1)
										sleep(trans_time)

										src.powerlevel = src.powerlevel_max
										src.ki = src.ki_max
										src.strength = src.strength_max
										src.defence = src.defence_max

										src.overlays -= src.goku_hair_ssj
										src.overlays -= src.gohan_adult_hair_ssj
										src.overlays -= src.gohan_teen_hair_ssj
										src.overlays -= src.future_gohan_hair_ssj
										src.overlays -= src.raditz_hair_ssj
										src.overlays -= src.vegeta_hair_ssj
										src.overlays -= src.trunks_long_hair_ssj

										src.overlays -= src.goku_hair_ussj
										src.overlays -= src.gohan_adult_hair_ussj
										src.overlays -= src.gohan_teen_hair_ussj
										src.overlays -= src.future_gohan_hair_ussj
										src.overlays -= src.vegeta_hair_ussj
										src.overlays -= src.trunks_long_hair_ussj

										src.overlays -= src.hair_ssj5
										src.overlays += src.hair_ssj6



										src.underlays -= aura
										src.underlays += aura_ultimate
										src.overlays += new /obj/Overlays/AuraTop
										spawn(25) src.underlays -= aura_ultimate
										spawn(25) src.overlays -= new /obj/Overlays/AuraTop

										src.overlays += src.big_blue_elec
										src.overlays -= src.big_red_elec
										src.overlays -= src.mystic_elec

										src.powerlevel *= 24
										src.ki *= 24
										src.strength *= 24
										src.defence *= 24

										src.speed = 0.3

										view(6) << "<font color = yellow>[src.name] screams as they transform into their hidden form, Super Saiyan Six!"
										if(src.dark)
											src.icon = 'Male - Dark SSJ6.dmi'
											src.icon_state = ""
											new/obj/techs/Overlays/Crater_Center(src.loc)
											src.form_7 = 1
											src.frozen = 0
											src.doing = 0
											return
										else
											src.icon = 'Male - SSJ6.dmi'
											src.icon_state = ""
											new/obj/techs/Overlays/Crater_Center(src.loc)
											src.form_7 = 1
											src.frozen = 0
											src.doing = 0
											return
								else
									if(!src.form_8)
										if(src.powerlevel_max >= 80000000)
											src.doing = 1
											src.icon_state = "enrage"
											src.frozen = 1
											Quake_Effect(src,duration=30,strength=1)
											sleep(trans_time)

											src.powerlevel = src.powerlevel_max
											src.ki = src.ki_max
											src.strength = src.strength_max
											src.defence = src.defence_max

											src.overlays -= src.goku_hair_ssj
											src.overlays -= src.gohan_adult_hair_ssj
											src.overlays -= src.gohan_teen_hair_ssj
											src.overlays -= src.future_gohan_hair_ssj
											src.overlays -= src.raditz_hair_ssj
											src.overlays -= src.vegeta_hair_ssj
											src.overlays -= src.trunks_long_hair_ssj

											src.overlays -= src.goku_hair_ussj
											src.overlays -= src.gohan_adult_hair_ussj
											src.overlays -= src.gohan_teen_hair_ussj
											src.overlays -= src.future_gohan_hair_ussj
											src.overlays -= src.vegeta_hair_ussj
											src.overlays -= src.trunks_long_hair_ussj

											src.overlays -= src.hair_ssj6
											src.overlays += src.hair_ssj6

											src.underlays -= aura
											src.underlays += aura_ultimate
											src.overlays += new /obj/Overlays/AuraTop
											spawn(25) src.underlays -= aura_ultimate
											spawn(25) src.overlays -= new /obj/Overlays/AuraTop

											src.overlays -= src.big_blue_elec
											src.overlays += src.big_red_elec
											src.overlays -= src.mystic_elec

											src.powerlevel *= 29
											src.ki *= 29
											src.strength *= 29
											src.defence *= 29

											src.block += 2
											src.dodge += 2
											src.critical += 2
											src.reflect += 2
											src.counter += 2

											src.speed = 0.3

											view(6) << "<font color = yellow>[src.name] screams as they transform into their hidden form, Super Saiyan Six point five!"
											if(src.dark)
												src.icon = 'Male - Dark SSJ6.dmi'
												src.icon_state = ""
												new/obj/techs/Overlays/Crater_Center(src.loc)
												src.form_8 = 1
												src.frozen = 0
												src.doing = 0
												return
											else
												src.icon = 'Male - SSJ6.dmi'
												src.icon_state = ""
												new/obj/techs/Overlays/Crater_Center(src.loc)
												src.form_8 = 1
												src.frozen = 0
												src.doing = 0
												return
									else
										if(!src.form_9)
											if(src.powerlevel_max >= 90000000)
												src.doing = 1
												src.icon_state = "enrage"
												src.frozen = 1
												Quake_Effect(src,duration=30,strength=1)
												sleep(trans_time)

												src.powerlevel = src.powerlevel_max
												src.ki = src.ki_max
												src.strength = src.strength_max
												src.defence = src.defence_max

												src.overlays -= src.goku_hair_ssj
												src.overlays -= src.gohan_adult_hair_ssj
												src.overlays -= src.gohan_teen_hair_ssj
												src.overlays -= src.future_gohan_hair_ssj
												src.overlays -= src.raditz_hair_ssj
												src.overlays -= src.vegeta_hair_ssj
												src.overlays -= src.trunks_long_hair_ssj

												src.overlays -= src.goku_hair_ussj
												src.overlays -= src.gohan_adult_hair_ussj
												src.overlays -= src.gohan_teen_hair_ussj
												src.overlays -= src.future_gohan_hair_ussj
												src.overlays -= src.vegeta_hair_ussj
												src.overlays -= src.trunks_long_hair_ussj

												src.overlays -= src.hair_ssj6
												src.overlays += src.hair_ssj7



												src.underlays -= aura
												src.underlays += aura_ultimate
												src.overlays += new /obj/Overlays/AuraTop
												spawn(25) src.underlays -= aura_ultimate
												spawn(25) src.overlays -= new /obj/Overlays/AuraTop
												src.overlays -= src.big_blue_elec
												src.overlays += src.big_red_elec
												src.overlays -= src.mystic_elec

												src.powerlevel *= 35
												src.ki *= 38
												src.strength *= 30
												src.defence *= 30

												src.speed = 0.3

												view(6) << "<font color = yellow>[src.name] screams as they transform into their hidden form, Super Saiyan Seven!"
												if(src.dark)
													src.icon = 'Male - Dark SSJ6.dmi'
													src.icon_state = ""
													new/obj/techs/Overlays/Crater_Center(src.loc)
													src.form_9 = 1
													src.frozen = 0
													src.doing = 0
													return
												else
													src.icon = 'Male - SSJ7.dmi'
													src.icon_state = ""
													new/obj/techs/Overlays/Crater_Center(src.loc)
													src.form_9 = 1
													src.frozen = 0
													src.doing = 0
													return
										else
											if(!src.form_10)
												if(src.powerlevel_max >= 3500000000)
													src.doing = 1
													src.icon_state = "enrage"
													src.frozen = 1
													Quake_Effect(src,duration=30,strength=1)
													sleep(trans_time)

													src.powerlevel = src.powerlevel_max
													src.ki = src.ki_max
													src.strength = src.strength_max
													src.defence = src.defence_max

													src.overlays -= src.goku_hair_ssj
													src.overlays -= src.gohan_adult_hair_ssj
													src.overlays -= src.gohan_teen_hair_ssj
													src.overlays -= src.future_gohan_hair_ssj
													src.overlays -= src.raditz_hair_ssj
													src.overlays -= src.vegeta_hair_ssj
													src.overlays -= src.trunks_long_hair_ssj

													src.overlays -= src.goku_hair_ussj
													src.overlays -= src.gohan_adult_hair_ussj
													src.overlays -= src.gohan_teen_hair_ussj
													src.overlays -= src.future_gohan_hair_ussj
													src.overlays -= src.vegeta_hair_ussj
													src.overlays -= src.trunks_long_hair_ussj

													src.overlays -= src.hair_ssj7
													src.overlays += src.hair_ssj8



													src.underlays -= aura
													src.underlays += aura_ultimate
													src.overlays += new /obj/Overlays/AuraTop
													spawn(25) src.underlays -= aura_ultimate
													spawn(25) src.overlays -= new /obj/Overlays/AuraTop
													src.overlays -= src.big_blue_elec
													src.overlays += src.big_red_elec
													src.overlays -= src.mystic_elec

													src.powerlevel *= 45
													src.ki *= 48
													src.strength *= 40
													src.defence *= 40

													src.speed = 0.3

													view(6) << "<font color = yellow>[src.name] screams as they transform into their hidden form, Super Saiyan Eight!"
													if(src.dark)
														src.icon = 'Male - Dark SSJ6.dmi'
														src.icon_state = ""
														new/obj/techs/Overlays/Crater_Center(src.loc)
														src.form_10 = 1
														src.frozen = 0
														src.doing = 0
														return
													else
														src.icon = 'Male - SSJ8.dmi'
														src.icon_state = ""
														new/obj/techs/Overlays/Crater_Center(src.loc)
														src.form_10 = 1
														src.frozen = 0
														src.doing = 0
														return
											else
												if(!src.form_11)
													if(src.powerlevel_max >= 4000000000)
														src.doing = 1
														src.icon_state = "enrage"
														src.frozen = 1
														Quake_Effect(src,duration=30,strength=1)
														sleep(trans_time)

														src.powerlevel = src.powerlevel_max
														src.ki = src.ki_max
														src.strength = src.strength_max
														src.defence = src.defence_max

														src.overlays -= src.goku_hair_ssj
														src.overlays -= src.gohan_adult_hair_ssj
														src.overlays -= src.gohan_teen_hair_ssj
														src.overlays -= src.future_gohan_hair_ssj
														src.overlays -= src.raditz_hair_ssj
														src.overlays -= src.vegeta_hair_ssj
														src.overlays -= src.trunks_long_hair_ssj

														src.overlays -= src.goku_hair_ussj
														src.overlays -= src.gohan_adult_hair_ussj
														src.overlays -= src.gohan_teen_hair_ussj
														src.overlays -= src.future_gohan_hair_ussj
														src.overlays -= src.vegeta_hair_ussj
														src.overlays -= src.trunks_long_hair_ussj

														src.overlays -= src.hair_ssj8
														src.overlays += src.hair_ssj9



														src.underlays -= aura
														src.underlays += aura_ultimate
														src.overlays += new /obj/Overlays/AuraTop
														spawn(25) src.underlays -= aura_ultimate
														spawn(25) src.overlays -= new /obj/Overlays/AuraTop
														src.overlays -= src.big_blue_elec
														src.overlays += src.big_red_elec
														src.overlays -= src.mystic_elec

														src.powerlevel *= 55
														src.ki *= 58
														src.strength *= 50
														src.defence *= 50

														src.speed = 0.3

														view(6) << "<font color = yellow>[src.name] screams as they transform into their hidden form, Super Saiyan Nine!"
														if(src.dark)
															src.icon = 'Male - Dark SSJ6.dmi'
															src.icon_state = ""
															new/obj/techs/Overlays/Crater_Center(src.loc)
															src.form_11 = 1
															src.frozen = 0
															src.doing = 0
															return
														else
															src.icon = 'Male - SSJ9.dmi'
															src.icon_state = ""
															new/obj/techs/Overlays/Crater_Center(src.loc)
															src.form_11 = 1
															src.frozen = 0
															src.doing = 0
															return
												else
													if(!src.form_12)
														if(src.powerlevel_max >= 6000000000)
															src.doing = 1
															src.icon_state = "enrage"
															src.frozen = 1
															Quake_Effect(src,duration=30,strength=1)
															sleep(trans_time)

															src.powerlevel = src.powerlevel_max
															src.ki = src.ki_max
															src.strength = src.strength_max
															src.defence = src.defence_max

															src.overlays -= src.goku_hair_ssj
															src.overlays -= src.gohan_adult_hair_ssj
															src.overlays -= src.gohan_teen_hair_ssj
															src.overlays -= src.future_gohan_hair_ssj
															src.overlays -= src.raditz_hair_ssj
															src.overlays -= src.vegeta_hair_ssj
															src.overlays -= src.trunks_long_hair_ssj

															src.overlays -= src.goku_hair_ussj
															src.overlays -= src.gohan_adult_hair_ussj
															src.overlays -= src.gohan_teen_hair_ussj
															src.overlays -= src.future_gohan_hair_ussj
															src.overlays -= src.vegeta_hair_ussj
															src.overlays -= src.trunks_long_hair_ussj

															src.overlays -= src.hair_ssj9
															src.overlays += src.hair_ssj10



															src.underlays -= aura
															src.underlays += aura_ultimate
															src.overlays += new /obj/Overlays/AuraTop
															spawn(25) src.underlays -= aura_ultimate
															spawn(25) src.overlays -= new /obj/Overlays/AuraTop
															src.overlays -= src.big_blue_elec
															src.overlays += src.big_red_elec
															src.overlays -= src.mystic_elec

															src.powerlevel *= 65
															src.ki *= 68
															src.strength *= 60
															src.defence *= 60

															src.speed = 0.3

															view(6) << "<font color = yellow>[src.name] screams as they transform into their hidden form, Super Saiyan Ten!"
															if(src.dark)
																src.icon = 'Male - Dark SSJ6.dmi'
																src.icon_state = ""
																new/obj/techs/Overlays/Crater_Center(src.loc)
																src.form_12 = 1
																src.frozen = 0
																src.doing = 0
																return
															else
																src.icon = 'Male - SSJ10.dmi'
																src.icon_state = ""
																new/obj/techs/Overlays/Crater_Center(src.loc)
																src.form_12 = 1
																src.frozen = 0
																src.doing = 0
																return
													else
														if(!src.form_13)
															if(src.powerlevel_max >= 7000000000)
																src.doing = 1
																src.icon_state = "enrage"
																src.frozen = 1
																Quake_Effect(src,duration=30,strength=1)
																sleep(trans_time)

																src.powerlevel = src.powerlevel_max
																src.ki = src.ki_max
																src.strength = src.strength_max
																src.defence = src.defence_max

																src.overlays -= src.goku_hair_ssj
																src.overlays -= src.gohan_adult_hair_ssj
																src.overlays -= src.gohan_teen_hair_ssj
																src.overlays -= src.future_gohan_hair_ssj
																src.overlays -= src.raditz_hair_ssj
																src.overlays -= src.vegeta_hair_ssj
																src.overlays -= src.trunks_long_hair_ssj

																src.overlays -= src.goku_hair_ussj
																src.overlays -= src.gohan_adult_hair_ussj
																src.overlays -= src.gohan_teen_hair_ussj
																src.overlays -= src.future_gohan_hair_ussj
																src.overlays -= src.vegeta_hair_ussj
																src.overlays -= src.trunks_long_hair_ussj

																src.overlays -= src.hair_ssj10
																src.overlays += src.hair_ssj11



																src.underlays -= aura
																src.underlays += aura_ultimate
																src.overlays += new /obj/Overlays/AuraTop
																spawn(25) src.underlays -= aura_ultimate
																spawn(25) src.overlays -= new /obj/Overlays/AuraTop
																src.overlays -= src.big_blue_elec
																src.overlays += src.big_red_elec
																src.overlays -= src.mystic_elec

																src.powerlevel *= 75
																src.ki *= 78
																src.strength *= 70
																src.defence *= 70

																src.speed = 0.3

																view(6) << "<font color = yellow>[src.name] screams as they transform into their hidden form, Super Saiyan eleven!"
																if(src.dark)
																	src.icon = 'Male - Dark SSJ6.dmi'
																	src.icon_state = ""
																	new/obj/techs/Overlays/Crater_Center(src.loc)
																	src.form_13 = 1
																	src.frozen = 0
																	src.doing = 0
																	return
																else
																	src.icon = 'Male - SSJ9.dmi'
																	src.icon_state = ""
																	new/obj/techs/Overlays/Crater_Center(src.loc)
																	src.form_13 = 1
																	src.frozen = 0
																	src.doing = 0
																	return
														else
															if(!src.form_14)
																if(src.powerlevel_max >= 8000000000)
																	src.doing = 1
																	src.icon_state = "enrage"
																	src.frozen = 1
																	Quake_Effect(src,duration=30,strength=1)
																	sleep(trans_time)

																	src.powerlevel = src.powerlevel_max
																	src.ki = src.ki_max
																	src.strength = src.strength_max
																	src.defence = src.defence_max

																	src.overlays -= src.goku_hair_ssj
																	src.overlays -= src.gohan_adult_hair_ssj
																	src.overlays -= src.gohan_teen_hair_ssj
																	src.overlays -= src.future_gohan_hair_ssj
																	src.overlays -= src.raditz_hair_ssj
																	src.overlays -= src.vegeta_hair_ssj
																	src.overlays -= src.trunks_long_hair_ssj

																	src.overlays -= src.goku_hair_ussj
																	src.overlays -= src.gohan_adult_hair_ussj
																	src.overlays -= src.gohan_teen_hair_ussj
																	src.overlays -= src.future_gohan_hair_ussj
																	src.overlays -= src.vegeta_hair_ussj
																	src.overlays -= src.trunks_long_hair_ussj

																	src.overlays -= src.hair_ssj11
																	src.overlays += src.hair_ssj12

																	src.underlays -= aura
																	src.underlays += aura_ultimate
																	src.overlays += new /obj/Overlays/AuraTop
																	spawn(25) src.underlays -= aura_ultimate
																	spawn(25) src.overlays -= new /obj/Overlays/AuraTop
																	src.overlays -= src.big_blue_elec
																	src.overlays += src.big_red_elec
																	src.overlays -= src.mystic_elec

																	src.powerlevel *= 85
																	src.ki *= 88
																	src.strength *= 80
																	src.defence *= 80

																	src.speed = 0.3

																	view(6) << "<font color = yellow>[src.name] screams as they transform into their hidden form, Super Saiyan Twelve!"
																	if(src.dark)
																		src.icon = 'Male - Dark SSJ6.dmi'
																		src.icon_state = ""
																		new/obj/techs/Overlays/Crater_Center(src.loc)
																		src.form_14 = 1
																		src.frozen = 0
																		src.doing = 0
																		return
																	else
																		src.icon = 'Male - SSJ12.dmi'
																		src.icon_state = ""
																		new/obj/techs/Overlays/Crater_Center(src.loc)
																		src.form_14 = 1
																		src.frozen = 0
																		src.doing = 0
																		return
															else
																if(!src.form_16)
																	if(src.powerlevel_max >= 10000000000)
																		src.doing = 1
																		src.icon_state = "enrage"
																		src.frozen = 1
																		Quake_Effect(src,duration=30,strength=1)
																		sleep(trans_time)

																		src.powerlevel = src.powerlevel_max
																		src.ki = src.ki_max
																		src.strength = src.strength_max
																		src.defence = src.defence_max

																		src.overlays -= src.goku_hair_ssj
																		src.overlays -= src.gohan_adult_hair_ssj
																		src.overlays -= src.gohan_teen_hair_ssj
																		src.overlays -= src.future_gohan_hair_ssj
																		src.overlays -= src.raditz_hair_ssj
																		src.overlays -= src.vegeta_hair_ssj
																		src.overlays -= src.trunks_long_hair_ssj

																		src.overlays -= src.goku_hair_ussj
																		src.overlays -= src.gohan_adult_hair_ussj
																		src.overlays -= src.gohan_teen_hair_ussj
																		src.overlays -= src.future_gohan_hair_ussj
																		src.overlays -= src.vegeta_hair_ussj
																		src.overlays -= src.trunks_long_hair_ussj

																		src.overlays -= src.hair_ssj12
																		src.overlays += src.hair_ssj13

																		src.underlays -= aura
																		src.underlays += aura_ultimate
																		src.overlays += new /obj/Overlays/AuraTop
																		spawn(25) src.underlays -= aura_ultimate
																		spawn(25) src.overlays -= new /obj/Overlays/AuraTop
																		src.overlays += src.big_blue_elec
																		src.overlays += src.big_red_elec
																		src.overlays -= src.mystic_elec

																		src.powerlevel *= 95
																		src.ki *= 98
																		src.strength *= 90
																		src.defence *= 90

																		src.speed = 0.2

																		view(6) << "<font color = yellow>[src.name] screams as they transform into their hidden form, Super Saiyan Thirteen!"
																		if(src.dark)
																			src.icon = 'Male - Dark SSJ6.dmi'
																			src.icon_state = ""
																			new/obj/techs/Overlays/Crater_Center(src.loc)
																			src.form_16 = 1
																			src.frozen = 0
																			src.doing = 0
																			return
																		else
																			src.icon = 'Male - SSJ13.dmi'
																			src.icon_state = ""
																			new/obj/techs/Overlays/Crater_Center(src.loc)
																			src.form_16 = 1
																			src.frozen = 0
																			src.doing = 0
																			return
																else
																	if(!src.form_17)
																		if(src.powerlevel_max >= 10000000000)
																			src.doing = 1
																			src.icon_state = "enrage"
																			src.frozen = 1
																			Quake_Effect(src,duration=30,strength=1)
																			sleep(trans_time)

																			src.powerlevel = src.powerlevel_max
																			src.ki = src.ki_max
																			src.strength = src.strength_max
																			src.defence = src.defence_max

																			src.overlays -= src.goku_hair_ssj
																			src.overlays -= src.gohan_adult_hair_ssj
																			src.overlays -= src.gohan_teen_hair_ssj
																			src.overlays -= src.future_gohan_hair_ssj
																			src.overlays -= src.raditz_hair_ssj
																			src.overlays -= src.vegeta_hair_ssj
																			src.overlays -= src.trunks_long_hair_ssj

																			src.overlays -= src.goku_hair_ussj
																			src.overlays -= src.gohan_adult_hair_ussj
																			src.overlays -= src.gohan_teen_hair_ussj
																			src.overlays -= src.future_gohan_hair_ussj
																			src.overlays -= src.vegeta_hair_ussj
																			src.overlays -= src.trunks_long_hair_ussj

																			src.overlays -= src.hair_ssj13
																			src.overlays += src.hair_ssj14

																			src.underlays -= aura
																			src.underlays += aura_ultimate
																			src.overlays += new /obj/Overlays/AuraTop
																			spawn(25) src.underlays -= aura_ultimate
																			spawn(25) src.overlays -= new /obj/Overlays/AuraTop
																			src.overlays -= src.big_blue_elec
																			src.overlays += src.small_blue_elec
																			src.overlays += src.big_red_elec
																			src.overlays -= src.mystic_elec

																			src.powerlevel *= 105
																			src.ki *= 108
																			src.strength *= 100
																			src.defence *= 100

																			src.speed = 0.1

																			view(6) << "<font color = yellow>[src.name] screams as they transform into their hidden form, Super Saiyan Fourteen!"
																			if(src.dark)
																				src.icon = 'Male - Dark SSJ6.dmi'
																				src.icon_state = ""
																				new/obj/techs/Overlays/Crater_Center(src.loc)
																				src.form_17 = 1
																				src.frozen = 0
																				src.doing = 0
																				return
																			else
																				src.icon = 'Male - SSJ14.dmi'
																				src.icon_state = ""
																				new/obj/techs/Overlays/Crater_Center(src.loc)
																				src.form_17 = 1
																				src.frozen = 0
																				src.doing = 0
																				return
																	else
																		if(!src.form_18)
																			if(src.powerlevel_max >= 20000000000)
																				src.doing = 1
																				src.icon_state = "enrage"
																				src.frozen = 1
																				Quake_Effect(src,duration=30,strength=1)
																				sleep(trans_time)

																				src.powerlevel = src.powerlevel_max
																				src.ki = src.ki_max
																				src.strength = src.strength_max
																				src.defence = src.defence_max

																				src.overlays -= src.goku_hair_ssj
																				src.overlays -= src.gohan_adult_hair_ssj
																				src.overlays -= src.gohan_teen_hair_ssj
																				src.overlays -= src.future_gohan_hair_ssj
																				src.overlays -= src.raditz_hair_ssj
																				src.overlays -= src.vegeta_hair_ssj
																				src.overlays -= src.trunks_long_hair_ssj

																				src.overlays -= src.goku_hair_ussj
																				src.overlays -= src.gohan_adult_hair_ussj
																				src.overlays -= src.gohan_teen_hair_ussj
																				src.overlays -= src.future_gohan_hair_ussj
																				src.overlays -= src.vegeta_hair_ussj
																				src.overlays -= src.trunks_long_hair_ussj

																				src.overlays -= src.hair_ssj14
																				src.overlays += src.hair_ssj15

																				src.underlays -= aura
																				src.underlays += aura_ultimate
																				src.overlays += new /obj/Overlays/AuraTop
																				spawn(25) src.underlays -= aura_ultimate
																				spawn(25) src.overlays -= new /obj/Overlays/AuraTop
																				src.overlays += src.big_blue_elec
																				src.overlays -= src.small_blue_elec
																				src.overlays -= src.big_red_elec
																				src.overlays += src.mystic_elec

																				src.powerlevel *= 115
																				src.ki *= 118
																				src.strength *= 110
																				src.defence *= 110

																				src.speed = 0.1

																				view(6) << "<font color = yellow>[src.name] screams as they transform into their hidden form, Super Saiyan Fifthteen!"
																				if(src.dark)
																					src.icon = 'Male - Dark SSJ6.dmi'
																					src.icon_state = ""
																					new/obj/techs/Overlays/Crater_Center(src.loc)
																					src.form_18 = 1
																					src.frozen = 0
																					src.doing = 0
																					return
																				else
																					src.icon = 'Male - SSJ15.dmi'
																					src.icon_state = ""
																					new/obj/techs/Overlays/Crater_Center(src.loc)
																					src.form_18 = 1
																					src.frozen = 0
																					src.doing = 0
																					return


																		else
																			if(!src.form_15)
																				if(src.fused)
																					if(src.powerlevel_max >= 1000000000)
																						src.doing = 1
																						src.icon_state = "enrage"
																						src.frozen = 1
																						Quake_Effect(src,duration=30,strength=1)
																						sleep(trans_time)

																						src.powerlevel = src.powerlevel_max
																						src.ki = src.ki_max
																						src.strength = src.strength_max
																						src.defence = src.defence_max

																						src.overlays -= src.goku_hair_ssj
																						src.overlays -= src.gohan_adult_hair_ssj
																						src.overlays -= src.gohan_teen_hair_ssj
																						src.overlays -= src.future_gohan_hair_ssj
																						src.overlays -= src.raditz_hair_ssj
																						src.overlays -= src.vegeta_hair_ssj
																						src.overlays -= src.trunks_long_hair_ssj

																						src.overlays -= src.goku_hair_ussj
																						src.overlays -= src.gohan_adult_hair_ussj
																						src.overlays -= src.gohan_teen_hair_ussj
																						src.overlays -= src.future_gohan_hair_ussj
																						src.overlays -= src.vegeta_hair_ussj
																						src.overlays -= src.trunks_long_hair_ussj

																						src.overlays -= src.hair_ssj5
																						src.overlays += src.hair_fssj4

																						src.underlays -= aura
																						src.underlays += aura_ultimate
																						src.overlays += new /obj/Overlays/AuraTop
																						spawn(25) src.underlays -= aura_ultimate
																						spawn(25) src.overlays -= new /obj/Overlays/AuraTop
																						src.overlays -= src.big_blue_elec
																						src.overlays += src.small_blue_elec
																						src.overlays += src.big_red_elec
																						src.overlays -= src.mystic_elec
																						src.overlays -= src.small_red_elec

																						src.powerlevel *= 95
																						src.ki *= 98
																						src.strength *= 90
																						src.defence *= 99

																						src.speed = 0.3

																						view(6) << "<font color = yellow>[src.name] screams as they transform into Super Saian 4, Fusion!"
																						if(src.dark)
																							src.icon = 'Male - FSSJ 4.dmi'
																							src.icon_state = ""
																							new/obj/techs/Overlays/Crater_Center(src.loc)
																							src.form_15 = 1
																							src.frozen = 0
																							src.doing = 0
																							return
																						else
																							src.icon = 'Male - FSSJ 4.dmi'
																							src.icon_state = ""
																							new/obj/techs/Overlays/Crater_Center(src.loc)
																							src.form_15 = 1
																							src.frozen = 0
																							src.doing = 0
																							return




mob/proc/SSJ_EXP()
	set background = 1
	if(src.ssj_level < 15)
		if(src.form_1 && !src.form_2 && !src.form_3 && !src.form_4 && !src.form_5)
			if(src.ssj_exp >= src.ssj_tnl)
				src.ssj_level ++
				src.ssj_exp = 0
				src.upkeep -= rand(4,6)

				if(src.upkeep < 5)
					src.upkeep = 5

				if(src.upkeep > 5 && src.ssj_level == 15)
					src.upkeep = 5

				if(src.ssj_level == 15)
					src << "\white You feel your body become used to the Super Saiyan form..."

			src.ssj_exp += rand(5,15)
			spawn(250) src.SSJ_EXP()


mob/proc/FORM1_EXP()
	set background = 1
	if(src.form_1_level < 15)
		if(src.form_1 && !src.form_2 && !src.form_3 && !src.form_4 && !src.form_5)
			if(src.form_1_exp >= src.form_1_tnl)
				src.form_1_level ++
				src.form_1_exp = 0
				src.upkeep -= rand(4,6)

				if(src.upkeep < 5)
					src.upkeep = 5

				if(src.upkeep > 5 && src.ssj_level == 15)
					src.upkeep = 5

				if(src.ssj_level == 15)
					src << "\white You feel your body become used to your new form..."

			src.form_1_exp += rand(5,15)
			spawn(250) src.FORM1_EXP()




