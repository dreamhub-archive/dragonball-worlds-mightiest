mob/proc/Namek_Trans()


	if(src.doing)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 1000000  && src.level >= 350)
				switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","No"))
					if("Yes")
						if(src.transforming)
							return
						if(src.form_1)
							return
						src.transforming = 1
						src.safe = 1
						src.doing = 1
						src.icon_state = "enrage"
						src.frozen = 1
						Quake_Effect(src,duration=50,strength=1)
						sleep(50)

						src.powerlevel_max *= 3
						src.ki_max *= 3
						src.strength_max *= 3
						src.defence_max *= 3

						src.speed = 3.2
						src.speed_max = 3.2

						src.powerlevel = src.powerlevel_max
						src.ki = src.ki_max
						src.strength = src.strength_max
						src.defence = src.defence_max

						view(6) << "<font color = green>[src.name] calms there mind, an fuse with Nail!"
						src.icon_state = ""
						new/obj/techs/Overlays/Crater_Small(src.loc)

						src.form_1 = 1
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						src.transforming = 0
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
						return
					if("No")
						return
		else
			if(!src.form_2)
				if(src.powerlevel_max >= 35000000  && src.level >= 800)
					switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","No"))
						if("Yes")
							if(src.transforming)
								return
							if(src.form_2)
								return
							src.transforming = 1
							src.safe = 1
							src.doing = 1
							src.icon_state = "enrage"
							src.frozen = 1
							Quake_Effect(src,duration=50,strength=1)
							sleep(50)

							src.powerlevel_max *= 4
							src.ki_max *= 4
							src.strength_max *= 4
							src.defence_max *= 4

							src.speed = 2
							src.speed_max = 2

							src.powerlevel = src.powerlevel_max
							src.ki = src.ki_max
							src.strength = src.strength_max
							src.defence = src.defence_max
							src.overlays += small_blue_elec

							view(6) << "<font color = green>[src.name] calms there mind an fuses with Kami!"
							src.icon_state = ""
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.form_2 = 1
							src.frozen = 0
							src.doing = 0
							src.safe = 0
							src.transforming = 0
							src.underlays -= aura
							src.underlays += aura_ultimate
							src.overlays += new /obj/Overlays/AuraTop
							spawn(25) src.underlays -= aura_ultimate
							spawn(25) src.overlays -= new /obj/Overlays/AuraTop
							return
						if("No")
							return
			else
				if(!src.form_3)
					if(src.powerlevel_max >= 80000000)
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

						src.powerlevel *= 2
						src.ki *= 2
						src.strength *= 2
						src.defence *= 2

						src.speed = 0.3

						src.overlays += mystic_elec

						view(6) << "<font color = green>[src.name] explodes in rage as he goes Super Namek!"
						src.icon_state = ""
						src.icon = 'Namek - Super.dmi'
						new/obj/techs/Overlays/Crater_Center(src.loc)
						src.underlays -= src.aura
						src.underlays += src.sn_aura
						spawn(25) src.underlays -= src.sn_aura
						src.form_3 = 1
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						return
				else
					if(!src.form_4)
						if(src.powerlevel_max >= 100000000)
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

							src.powerlevel *= 4
							src.ki *= 4
							src.strength *= 4
							src.defence *= 4

							src.speed = 0.2

							src.overlays += mystic_elec

							view(6) << "<font color = green>[src.name] explodes in rage as he goes Super Namek 2!"
							src.icon_state = ""
							src.icon = 'Namek - Super2.dmi'
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.underlays -= src.aura
							src.underlays += src.sn_aura
							spawn(25) src.underlays -= src.sn_aura
							src.form_4 = 1
							src.frozen = 0
							src.doing = 0
							src.safe = 0
							return
					else
						if(!src.form_5)
							if(src.powerlevel_max >= 1000000000)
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

								src.powerlevel *= 5
								src.ki *= 5
								src.strength *= 5
								src.defence *= 5

								src.speed = 0.1

								src.overlays += mystic_elec

								view(6) << "<font color = green>[src.name] explodes in rage as he goes Super Namek 3!"
								src.icon_state = ""
								src.icon = 'Namek - Super3.dmi'
								new/obj/techs/Overlays/Crater_Center(src.loc)
								src.underlays -= src.aura
								src.underlays += src.sn_aura
								spawn(25) src.underlays -= src.sn_aura
								src.form_5 = 1
								src.frozen = 0
								src.doing = 0
								src.safe = 0
								return
						else
							if(!src.form_6)
								if(src.powerlevel_max >= 2000000000)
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

									src.powerlevel *= 6
									src.ki *= 6
									src.strength *= 6
									src.defence *= 6

									src.speed = 0.1

									src.overlays += mystic_elec

									view(6) << "<font color = green>[src.name] Kills piccolo and become one of the strongest!"
									src.icon_state = ""
									src.icon = 'Namek - Super3.dmi'
									new/obj/techs/Overlays/Crater_Center(src.loc)
									src.underlays -= src.aura
									src.underlays += src.sn_aura
									spawn(25) src.underlays -= src.sn_aura
									src.form_6 = 1
									src.frozen = 0
									src.doing = 0
									src.safe = 0
									return
							else
								if(!src.form_7)
									if(src.powerlevel_max >= 3000000000)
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
										src.ki *= 7
										src.strength *= 7
										src.defence *= 7

										src.speed = 0.1

										src.overlays += mystic_elec

										view(6) << "<font color = green>[src.name] Kills the second strongest namek and becomes the second strongest!"
										src.icon_state = ""
										src.icon = 'Namek - Super3.dmi'
										new/obj/techs/Overlays/Crater_Center(src.loc)
										src.underlays -= src.aura
										src.underlays += src.sn_aura
										spawn(25) src.underlays -= src.sn_aura
										src.form_7 = 1
										src.frozen = 0
										src.doing = 0
										src.safe = 0
										return
								else
									if(!src.form_8)
										if(src.powerlevel_max >= 100000000000)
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

											src.powerlevel *= 8
											src.ki *= 8
											src.strength *= 8
											src.defence *= 8

											src.speed = 0.1

											src.overlays += mystic_elec

											view(6) << "<font color = green>[src.name] Destroys planet Namek and is now the strongest Namek!"
											src.icon_state = ""
											src.icon = 'Namek - Super.dmi'
											new/obj/techs/Overlays/Crater_Center(src.loc)
											src.underlays -= src.aura
											src.underlays += src.sn_aura
											spawn(25) src.underlays -= src.sn_aura
											src.form_8 = 1
											src.frozen = 0
											src.doing = 0
											src.safe = 0
											return
									else
										if(!src.form_9)
											if(src.powerlevel_max >= 250000000000)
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

												src.powerlevel *= 9
												src.ki *= 9
												src.strength *= 9
												src.defence *= 9

												src.speed = 0.1

												src.overlays += mystic_elec

												view(6) << "<font color = green>[src.name] (think he was strongest) and become Metalic (UBER)!"
												src.icon_state = ""
												src.icon = 'Namek - Super4.dmi'
												new/obj/techs/Overlays/Crater_Center(src.loc)
												src.underlays -= src.aura
												src.underlays += src.sn_aura
												spawn(25) src.underlays -= src.sn_aura
												src.form_9 = 1
												src.frozen = 0
												src.doing = 0
												src.safe = 0
												return








