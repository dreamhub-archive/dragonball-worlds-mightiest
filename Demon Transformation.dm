mob/proc/Demon_Trans()
	var/transtime = 50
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
				sleep(transtime)

				src.powerlevel = src.powerlevel_max
				src.ki = src.ki_max
				src.strength = src.strength_max
				src.defence = src.defence_max

				src.powerlevel *= 12
				src.ki *= 10
				src.strength *= 12
				src.defence *= 8

				src.speed = 3.7

				view(6) << "<font color = maroon>[src.name] transforms into their Demonic Will Form!"
				src.icon_state = ""
				src.icon = 'DemonForm2.dmi'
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
				if(src.powerlevel_max >= 350000)

					src.safe = 1
					src.doing = 1
					src.icon_state = "enrage"
					src.frozen = 1
					Quake_Effect(src,duration=50,strength=1)
					sleep(transtime)

					src.powerlevel = src.powerlevel_max
					src.ki = src.ki_max
					src.strength = src.strength_max
					src.defence = src.defence_max

					src.powerlevel *= 17
					src.ki *= 15
					src.strength *= 17
					src.defence *= 13

					src.speed = 2.7
					src.overlays += demon_elec_2



					view(6) << "<font color = maroon>[src.name] transforms into their Demonic Ascension Form!"
					src.icon_state = ""
					src.icon = 'DemonForm3.dmi'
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
					if(src.powerlevel_max >= 1000000)
						src.safe = 1
						src.doing = 1
						src.icon_state = "enrage"
						src.frozen = 1
						Quake_Effect(src,duration=50,strength=1)
						sleep(transtime)

						src.powerlevel = src.powerlevel_max
						src.ki = src.ki_max
						src.strength = src.strength_max
						src.defence = src.defence_max

						src.powerlevel *= 27
						src.ki *= 25
						src.strength *= 27
						src.defence *= 24

						src.speed = 1.3

						view(6) << "<font color = maroon>[src.name] Morphs into their Pure Evil Form!"
						src.icon_state = ""
						src.icon = 'DemonForm4.dmi'
						src.overlays -= demon_elec_2
						src.overlays += demon_elec
						src.underlays -= aura
						src.underlays += ssj_aura
						spawn(25) src.underlays -= ssj_aura
						new/obj/techs/Overlays/Crater_Center(src.loc)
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
							sleep(transtime)

							src.powerlevel = src.powerlevel_max
							src.ki = src.ki_max
							src.strength = src.strength_max
							src.defence = src.defence_max

							src.powerlevel *= 32
							src.ki *= 30
							src.strength *= 31
							src.defence *= 28

							src.speed = 1.3
							src.underlays -= aura
							src.underlays += ssj_aura
							spawn(25) src.underlays -= ssj_aura
							view(6) << "<font color = maroon>[src.name] raises his power to maximum!"
							src.icon_state = ""
							src.icon = 'Demon - Form 4.dmi'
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
								sleep(transtime)

								src.powerlevel = src.powerlevel_max
								src.ki = src.ki_max
								src.strength = src.strength_max
								src.defence = src.defence_max

								src.powerlevel *= 42
								src.ki *= 40
								src.strength *= 41
								src.defence *= 38

								src.speed = 1.5

								src.overlays -= demon_elec
								src.underlays -= aura
								src.underlays += ssj_aura
								spawn(25) src.underlays -= ssj_aura
								view(6) << "<font color = maroon>[src.name] transforms into his Pure Demonic Form!"
								src.icon_state = ""
								src.icon = 'Copy of Demon - Form 4.dmi'
								new/obj/techs/Overlays/Crater_Center(src.loc)
								src.form_5 = 1
								src.frozen = 0
								src.doing = 0
								src.safe = 0
								return
						else
							if(!src.form_6)
								if(src.powerlevel_max >= 15000000)
									src.safe = 1
									src.doing = 1
									src.icon_state = "enrage"
									src.frozen = 1
									Quake_Effect(src,duration=50,strength=1)
									sleep(transtime)

									src.powerlevel = src.powerlevel_max
									src.ki = src.ki_max
									src.strength = src.strength_max
									src.defence = src.defence_max

									src.powerlevel *= 52
									src.ki *= 50
									src.strength *= 51
									src.defence *= 48

									src.speed = 1.9

									src.overlays -= demon_elec
									src.overlays += big_red_elec
									src.underlays -= aura
									src.underlays += ssj_aura
									spawn(25) src.underlays -= ssj_aura
									view(6) << "<font color = maroon>[src.name] screams as he becomes one with the Satan!"
									src.icon_state = ""
									src.icon = 'Copy of Demon - Form 4.dmi'
									new/obj/techs/Overlays/Crater_Center(src.loc)
									src.form_6 = 1
									src.frozen = 0
									src.doing = 0
									src.safe = 0
									return
							else
								if(!src.form_7)
									if(src.powerlevel_max >= 20000000)
										src.safe = 1
										src.doing = 1
										src.icon_state = "enrage"
										src.frozen = 1
										Quake_Effect(src,duration=50,strength=1)
										sleep(transtime)

										src.powerlevel = src.powerlevel_max
										src.ki = src.ki_max
										src.strength = src.strength_max
										src.defence = src.defence_max

										src.powerlevel *= 60
										src.ki *= 60
										src.strength *= 61
										src.defence *= 59

										src.speed = 0.9

										src.overlays -= demon_elec
										src.overlays += big_red_elec
										src.underlays -= aura
										src.underlays += ssj_aura
										spawn(25) src.underlays -= ssj_aura
										view(6) << "<font color = maroon>[src.name] screams as he becomes the Devils syndicate!"
										src.icon_state = ""
										src.icon = 'Demon - Form 6.dmi'
										new/obj/techs/Overlays/Crater_Center(src.loc)
										src.form_7 = 1
										src.frozen = 0
										src.doing = 0
										src.safe = 0
										return
								else
									if(!src.form_8)
										if(src.powerlevel_max >= 30000000)
											src.safe = 1
											src.doing = 1
											src.icon_state = "enrage"
											src.frozen = 1
											Quake_Effect(src,duration=50,strength=1)
											sleep(transtime)

											src.powerlevel = src.powerlevel_max
											src.ki = src.ki_max
											src.strength = src.strength_max
											src.defence = src.defence_max

											src.powerlevel *= 70
											src.ki *= 70
											src.strength *= 70
											src.defence *= 70

											src.speed = 0.9

											src.overlays -= demon_elec
											src.overlays += big_red_elec
											src.underlays -= aura
											src.underlays += ssj_aura
											spawn(25) src.underlays -= ssj_aura
											view(6) << "<font color = maroon>[src.name] powers up to there full limit!"
											src.icon_state = ""
											src.icon = 'Demon - Form 6.dmi'
											new/obj/techs/Overlays/Crater_Center(src.loc)
											src.form_8 = 1
											src.frozen = 0
											src.doing = 0
											src.safe = 0
											return
									else
										if(!src.form_9)
											if(src.powerlevel_max >= 40000000)
												src.safe = 1
												src.doing = 1
												src.icon_state = "enrage"
												src.frozen = 1
												Quake_Effect(src,duration=50,strength=1)
												sleep(transtime)

												src.powerlevel = src.powerlevel_max
												src.ki = src.ki_max
												src.strength = src.strength_max
												src.defence = src.defence_max

												src.powerlevel *= 90
												src.ki *= 90
												src.strength *= 90
												src.defence *= 90

												src.speed = 0.1

												src.overlays -= demon_elec
												src.overlays += big_red_elec
												src.underlays -= aura
												src.underlays += ssj_aura
												spawn(25) src.underlays -= ssj_aura
												view(6) << "<font color = maroon>[src.name] becomes angry as he becomes a King Demon!"
												src.icon_state = ""
												src.icon = 'DemonForm5.dmi'
												new/obj/techs/Overlays/Crater_Center(src.loc)
												src.form_9 = 1
												src.frozen = 0
												src.doing = 0
												src.safe = 0
												return
