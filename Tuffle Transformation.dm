mob/var/obtain_super = 0
mob/var/obtain_super_2 = 0



mob/proc/Tuffle_Trans()


	if(src.doing)
		return
	if(src.KO)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 100000  && src.infect_kill >= 10 && src.karma =="Evil")
				switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","No"))
					if("Yes")
						if(src.transforming)
							return
						if(src.form_1)
							return
						src.transforming = 1
						src.form_1 = 1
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

						view(6) << "<font color = white>[src.name] takes over their hosts body and morphs into Infected Form!"
						src.icon_state = ""
						src.icon = 'Bebi - Form 2.dmi'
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
				if(src.powerlevel_max >= 2500000  && src.infect_kill >= 50 && src.karma =="Evil" && src.karma_rating >= 20)
					switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","No"))
						if("Yes")
							if(src.transforming)
								return
							if(src.form_2)
								return
							src.transforming = 1
							src.form_2 = 1

							src.safe = 1
							src.doing = 1
							src.icon_state = "enrage"
							src.frozen = 1
							Quake_Effect(src,duration=50,strength=1)
							sleep(50)

							src.powerlevel_max *= 3
							src.ki_max *= 2
							src.strength_max *= 4
							src.defence_max *= 4

							src.speed = 2.2
							src.speed_max = 2.2

							src.powerlevel = src.powerlevel_max
							src.ki = src.ki_max
							src.strength = src.strength_max
							src.defence = src.defence_max

							view(6) << "<font color = white>[src.name] transforms into their Infected Form 2!"
							src.icon_state = ""
							src.icon = 'Bebi - Form 3.dmi'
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
				if(!src.form_3)
					if(src.powerlevel_max >= 30000000  && src.infect_kill >=100)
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
						src.ki *= 13
						src.strength *= 10
						src.defence *= 10

						src.speed = 3.8

						src.overlays += big_red_elec

						view(6) << "<font color = yellow>[src.name] explodes in rage as he goes Super Tuffle!"
						src.icon_state = ""
						new/obj/techs/Overlays/Crater_Center(src.loc)
						src.underlays -= src.aura
						src.underlays += aura_ultimate
						src.overlays += new /obj/Overlays/AuraTop
						spawn(25) src.underlays -= aura_ultimate
						spawn(25) src.overlays -= new /obj/Overlays/AuraTop
						src.form_3 = 1
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						return
				else
					if(!src.form_4)
						if(src.powerlevel_max >= 50000000)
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

							src.powerlevel *= 13
							src.ki *= 16
							src.strength *= 13
							src.defence *= 13

							src.speed = 3.8

							src.overlays -= big_red_elec

							view(6) << "<font color = yellow>[src.name] explodes in rage as he grown to an enormous siza and sprouts golden fur!"
							src.icon_state = ""
							src.icon = 'Bebi-Form 4.dmi'
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.overlays += new /obj/Overlays/Super_Tuffle_Head
							src.underlays -= aura
							src.underlays += aura_ultimate
							src.overlays += new /obj/Overlays/AuraTop
							spawn(25) src.underlays -= aura_ultimate
							spawn(25) src.overlays -= new /obj/Overlays/AuraTop
							src.form_4 = 1
							src.frozen = 0
							src.doing = 0
							src.safe = 0
							return
					else
						if(!src.form_5)
							if(src.powerlevel_max >= 60000000)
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

								src.powerlevel *= 20
								src.ki *= 20
								src.strength *= 20
								src.defence *= 20

								src.speed = 2.8

								src.overlays -= big_red_elec

								view(6) << "<font color = yellow>[src.name] Shrinks as he transform into his super form!"
								src.icon_state = ""
								new/obj/techs/Overlays/Crater_Center(src.loc)
								src.underlays -= aura
								src.underlays += ssj_aura
								spawn(25) src.underlays -= ssj_aura
								src.underlays += aura_ultimate
								src.overlays += new /obj/Overlays/AuraTop
								spawn(25) src.underlays -= aura_ultimate
								spawn(25) src.overlays -= new /obj/Overlays/AuraTop
								src.overlays = null
								src.icon = 'Bebi-Form 5.dmi'
								src.form_5 = 1
								src.frozen = 0
								src.doing = 0
								src.safe = 0
								return
