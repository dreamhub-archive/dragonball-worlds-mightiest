mob/proc/Bio_Trans()


	if(src.doing)
		return
	if(src.KO)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 1000000  && src.absorb_kill >= 25)
				switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","No"))
					if("Yes")
						if(src.transforming)
							return
						if(src.form_1)
							return
						src.form_1 = 1
						src.transforming = 1
						src.safe = 1
						src.doing = 1
						src.icon_state = "enrage"
						src.frozen = 1
						Quake_Effect(src,duration=50,strength=1)
						sleep(50)

						src.powerlevel_max *= 2.5
						src.ki_max *= 2.5
						src.strength_max *= 2.5
						src.defence_max *= 2.5

						src.speed = 3.7
						src.speed_max = 3.7

						src.powerlevel = src.powerlevel_max
						src.ki = src.ki_max
						src.strength = src.strength_max
						src.defence = src.defence_max

						view(6) << "<font color = green>[src.name] transforms into their Imperfect Form!"
						src.icon_state = ""
						src.icon = 'Bio Android - Form 2.dmi'
						new/obj/techs/Overlays/Crater_Small(src.loc)
						src.underlays -= aura
						src.underlays += aura_ultimate
						src.overlays += new /obj/Overlays/AuraTop
						spawn(25) src.underlays -= aura_ultimate
						spawn(25) src.overlays -= new /obj/Overlays/AuraTop
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						src.transforming = 0
						return
					else
						return
		else
			if(!src.form_2)
				if(src.powerlevel_max >= 25000000  && src.absorb_kill >= 50)
					switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","No"))
						if("Yes")
							if(src.transforming)
								return
							if(src.form_2)
								return
							src.transforming = 1
							src.form_2 = 1
							src.contents -= new/obj/Techniques/Bio_Android/Absorb

							src.safe = 1
							src.doing = 1
							src.icon_state = "enrage"
							src.frozen = 1
							Quake_Effect(src,duration=50,strength=1)
							sleep(50)

							src.powerlevel_max *= 4
							src.ki_max *= 2
							src.strength_max *= 4
							src.defence_max *= 3

							src.speed = 2.2
							src.speed_max = 2.2

							src.powerlevel = src.powerlevel_max
							src.ki = src.ki_max
							src.strength = src.strength_max
							src.defence = src.defence_max

							view(6) << "<font color = green>[src.name] transforms into their Perfect Form!"
							src.icon_state = ""
							src.icon = 'Bio Android - Form 3.dmi'
							new/obj/techs/Overlays/Crater_Small(src.loc)
							src.underlays -= aura
							src.underlays += aura_ultimate
							src.overlays += new /obj/Overlays/AuraTop
							spawn(25) src.underlays -= aura_ultimate
							spawn(25) src.overlays -= new /obj/Overlays/AuraTop
							src.frozen = 0
							src.doing = 0
							src.safe = 0
							src.transforming = 0
							src.verbs += new/mob/learn/verb/Createcell
							src.learn_celljr = 1
							src << "<center><font color = white> .:: You learn to make cell jrs ::.</font></center></center>"

							return
						else
							return
			else
				if(!src.form_3)
					if(src.powerlevel_max >= 90000000  && src.level >= 1250)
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
						src.strength *= 10
						src.defence *= 10

						src.speed = 0.5

						src.overlays += small_blue_elec
						src.underlays -= aura
						src.underlays += aura_ultimate
						src.overlays += new /obj/Overlays/AuraTop
						spawn(25) src.underlays -= aura_ultimate
						spawn(25) src.overlays -= new /obj/Overlays/AuraTop
						view(6) << "<font color = green>[src.name] changes into their Ultimate Perfect Form!"
						src.icon_state = ""
						src.icon = 'Bio Android - Form 4.dmi'
						new/obj/techs/Overlays/Crater_Center(src.loc)
						src.form_3 = 1
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						return
				else
					if(!src.form_4)
						if(src.powerlevel_max >= 100000000  && src.level >= 1500)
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

							src.powerlevel *= 10
							src.ki *= 10
							src.strength *= 15
							src.defence *= 15

							src.speed = 0.5

							src.overlays += small_blue_elec
							src.underlays -= aura
							src.underlays += aura_ultimate
							src.overlays += new /obj/Overlays/AuraTop
							spawn(25) src.underlays -= aura_ultimate
							spawn(25) src.overlays -= new /obj/Overlays/AuraTop
							view(6) << "<font color = green>[src.name] changes into their Excelled Form!"
							src.icon_state = ""
							src.icon = 'Bio Android - Form 5.dmi'
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.form_4 = 1
							src.frozen = 0
							src.doing = 0
							src.safe = 0
							return
					else
						if(!src.form_5)
							if(src.powerlevel_max >= 150000000  && src.level >= 2000)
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

								src.powerlevel *= 10
								src.ki *= 10
								src.strength *= 15
								src.defence *= 15

								src.speed = 0.5

								src.overlays += small_blue_elec
								src.underlays -= aura
								src.underlays += aura_ultimate
								src.overlays += new /obj/Overlays/AuraTop
								spawn(25) src.underlays -= aura_ultimate
								spawn(25) src.overlays -= new /obj/Overlays/AuraTop
								view(6) << "<font color = green>[src.name] changes into their Super Form!"
								src.icon_state = ""
								src.icon = 'Bio Android - Form 6.dmi'
								new/obj/techs/Overlays/Crater_Center(src.loc)
								src.form_5 = 1
								src.frozen = 0
								src.doing = 0
								src.safe = 0
								return
						else
							if(!src.form_6)
								if(src.powerlevel_max >= 200000000  && src.level >= 5000)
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

									src.powerlevel *= 10
									src.ki *= 10
									src.strength *= 15
									src.defence *= 15

									src.speed = 0.1

									src.overlays += small_blue_elec
									src.underlays -= aura
									src.underlays += aura_ultimate
									src.overlays += new /obj/Overlays/AuraTop
									spawn(25) src.underlays -= aura_ultimate
									spawn(25) src.overlays -= new /obj/Overlays/AuraTop
									view(6) << "<font color = green>[src.name] changes into their Demon Form!"
									src.icon_state = ""
									src.icon = 'Bio Android - Form 7.dmi'
									new/obj/techs/Overlays/Crater_Center(src.loc)
									src.form_6 = 1
									src.frozen = 0
									src.doing = 0
									src.safe = 0
									return



