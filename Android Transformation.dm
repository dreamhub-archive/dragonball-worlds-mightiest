mob/proc/Android_Trans()


	if(src.doing)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 1000000  && src.chip >= 6 && src.kills >= 70)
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

						src.powerlevel_max *= 2
						src.ki_max *= 2
						src.strength_max *= 2
						src.defence_max *= 2

						src.speed = 3.7
						src.speed_max = 3.7

						src.powerlevel = src.powerlevel_max
						src.ki = src.ki_max
						src.strength = src.strength_max
						src.defence = src.defence_max
						src.underlays -= aura
						src.underlays += ssj_aura
						spawn(25) src.underlays -= ssj_aura
						view(6) << "<font color = blue>[src.name] transforms into their Prototype Form!"
						src.icon_state = ""
						src.icon = 'Android - Form 2.dmi'
						src.overlays += android_elec
						new/obj/techs/Overlays/Crater_Small(src.loc)
						src.form_1 = 1
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						src.transforming = 0
						return
					else
						return
		else
			if(!src.form_2)
				if(src.powerlevel_max >= 50000000  && src.chip >= 6 && src.kills >= 100)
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

							src.powerlevel_max *= 3
							src.ki_max *= 3
							src.strength_max *= 3
							src.defence_max *= 3

							src.speed = 2.2
							src.speed_max = 2.2

							src.powerlevel = src.powerlevel_max
							src.ki = src.ki_max
							src.strength = src.strength_max
							src.defence = src.defence_max

							src.overlays -= android_elec
							src.overlays += ultimate_elec
							src.overlays -= goku_hair
							src.overlays -= vegeta_hair
							src.overlays -= gohan_teen_hair
							src.overlays -= gohan_adult_hair
							src.overlays -= trunks_long_hair
							src.overlays -= future_gohan_hair
							src.overlays -= goku_hair_ssj
							src.overlays -= raditz_hair
							src.overlays -= raditz_hair_ssj
							src.overlays += src.hair_droid
							src.underlays -= aura
							src.underlays += ssj_aura
							spawn(25) src.underlays -= ssj_aura
							view(6) << "<font color = blue>[src.name] transforms into their Complete Form!"
							src.icon_state = ""
							src.icon = 'Android - Form 3.dmi'
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.form_2 = 1
							src.frozen = 0
							src.doing = 0
							src.safe = 0
							src.transforming = 0
							return
						else
							return
			else
				if(!src.form_3)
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

						src.powerlevel *= 3
						src.ki *= 3
						src.strength *= 3
						src.defence *= 3

						src.speed = 0.4

						src.overlays += ultimate_elec

						view(6) << "<font color = red>[src.name] explodes in rage as he goes Super Android!"
						src.icon_state = ""
						new/obj/techs/Overlays/Crater_Center(src.loc)
						src.underlays -= src.aura
						src.underlays += src.sa_aura
						spawn(25) src.underlays -= src.sa_aura
						src.form_3 = 1
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						return
				else
					if(!src.form_4)
						if(src.powerlevel_max >= 150000000)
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

							src.powerlevel *= 3
							src.ki *= 3
							src.strength *= 3
							src.defence *= 3

							src.speed = 0.1

							src.overlays += ultimate_elec

							view(6) << "<font color = red>[src.name] explodes in rage as he Become Gero's Favorite(atleast he thought)!"
							src.icon_state = ""
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.underlays -= src.aura
							src.underlays += src.sa_aura
							spawn(25) src.underlays -= src.sa_aura
							src.form_4 = 1
							src.frozen = 0
							src.doing = 0
							src.safe = 0
							return
					else
						if(!src.form_5)
							if(src.powerlevel_max >= 6000000000000  && src.kills >= 500)
								switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","No"))
									if("Yes")
										if(src.transforming)
											return
										if(src.form_5)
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

										src.speed = 2.2
										src.speed_max = 2.2

										src.powerlevel = src.powerlevel_max
										src.ki = src.ki_max
										src.strength = src.strength_max
										src.defence = src.defence_max

										src.overlays -= android_elec
										src.overlays += ultimate_elec
										src.overlays -= goku_hair
										src.overlays -= vegeta_hair
										src.overlays -= gohan_teen_hair
										src.overlays -= gohan_adult_hair
										src.overlays -= trunks_long_hair
										src.overlays -= future_gohan_hair
										src.overlays -= goku_hair_ssj
										src.overlays -= raditz_hair
										src.overlays -= raditz_hair_ssj
										src.overlays -= src.hair_droid
										src.underlays -= aura
										src.underlays += ssj_aura
										spawn(25) src.underlays -= ssj_aura
										view(6) << "<font color = blue>[src.name] transforms into their Hidden Form!"
										src.icon_state = ""
										src.icon = 'Android - Form 4.dmi'
										new/obj/techs/Overlays/Crater_Center(src.loc)
										src.form_5 = 1
										src.frozen = 0
										src.doing = 0
										src.safe = 0
										src.transforming = 0
										return
									else
										return
						else
							if(!src.form_6)
								if(src.powerlevel_max >= 7000000000000  && src.kills >= 600)
									switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","No"))
										if("Yes")
											if(src.transforming)
												return
											if(src.form_6)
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

											src.speed = 2.2
											src.speed_max = 2.2

											src.powerlevel = src.powerlevel_max
											src.ki = src.ki_max
											src.strength = src.strength_max
											src.defence = src.defence_max

											src.overlays -= android_elec
											src.overlays += ultimate_elec
											src.overlays -= goku_hair
											src.overlays -= vegeta_hair
											src.overlays -= gohan_teen_hair
											src.overlays -= gohan_adult_hair
											src.overlays -= trunks_long_hair
											src.overlays -= future_gohan_hair
											src.overlays -= goku_hair_ssj
											src.overlays -= raditz_hair
											src.overlays -= raditz_hair_ssj
											src.overlays -= src.hair_droid
											src.underlays -= aura
											src.underlays += ssj_aura
											spawn(25) src.underlays -= ssj_aura
											view(6) << "<font color = blue>[src.name] transforms into their Super Hidden Form!"
											src.icon_state = ""
											src.icon = 'Android - Form 5.dmi'
											new/obj/techs/Overlays/Crater_Center(src.loc)
											src.form_6 = 1
											src.frozen = 0
											src.doing = 0
											src.safe = 0
											src.transforming = 0
											return
										else
											return
							else
								if(!src.form_7)
									if(src.powerlevel_max >= 8000000000000  && src.kills >= 700)
										switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","No"))
											if("Yes")
												if(src.transforming)
													return
												if(src.form_7)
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

												src.speed = 2.2
												src.speed_max = 2.2

												src.powerlevel = src.powerlevel_max
												src.ki = src.ki_max
												src.strength = src.strength_max
												src.defence = src.defence_max

												src.overlays -= android_elec
												src.overlays += ultimate_elec
												src.overlays -= goku_hair
												src.overlays -= vegeta_hair
												src.overlays -= gohan_teen_hair
												src.overlays -= gohan_adult_hair
												src.overlays -= trunks_long_hair
												src.overlays -= future_gohan_hair
												src.overlays -= goku_hair_ssj
												src.overlays -= raditz_hair
												src.overlays -= raditz_hair_ssj
												src.overlays -= src.hair_droid
												src.underlays -= aura
												src.underlays += ssj_aura
												spawn(25) src.underlays -= ssj_aura
												view(6) << "<font color = blue>[src.name] say Hey I can Take Over The Universe now ,Uber Form!"
												src.icon_state = ""
												src.icon = 'Android - Form 6.dmi'
												new/obj/techs/Overlays/Crater_Center(src.loc)
												src.form_7 = 1
												src.frozen = 0
												src.doing = 0
												src.safe = 0
												src.transforming = 0
												return
											else
												return










































