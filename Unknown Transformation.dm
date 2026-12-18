mob/proc/Unknown_Trans()


	if(src.doing)
		return
	if(src.KO)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 100000)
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

						view(6) << "<font color = green>[src.name] transforms into their Second Form!"
						src.icon_state = ""
						src.icon = 'New race 2 form .dmi'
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
				if(src.powerlevel_max >= 2500000)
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

							view(6) << "<font color = green>[src.name] transforms into their Thrid Form!"
							src.icon_state = ""
							src.icon = 'New race 3 Form.dmi'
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
					if(src.powerlevel_max >= 30000000)
						switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","No"))
							if("Yes")
								if(src.transforming)
									return
								if(src.form_3)
									return
								src.transforming = 1
								src.form_3 = 1

								src.safe = 1
								src.doing = 1
								src.icon_state = "enrage"
								src.frozen = 1
								Quake_Effect(src,duration=50,strength=1)
								sleep(50)

								src.powerlevel_max *= 5
								src.ki_max *= 3
								src.strength_max *= 5
								src.defence_max *= 4

								src.speed = 1.4
								src.speed_max = 1.4

								src.powerlevel = src.powerlevel_max
								src.ki = src.ki_max
								src.strength = src.strength_max
								src.defence = src.defence_max

								view(6) << "<font color = green>[src.name] transforms into their Fourth Form!"
								src.icon_state = ""
								src.icon = 'New Race 100% .dmi'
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
					if(!src.form_4)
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

							src.powerlevel *= 7
							src.ki *= 10
							src.strength *= 7
							src.defence *= 7

							src.speed = 1.5

							src.overlays += small_blue_elec
							src.underlays -= aura
							src.underlays += aura_ultimate
							src.overlays += new /obj/Overlays/AuraTop
							spawn(25) src.underlays -= aura_ultimate
							spawn(25) src.overlays -= new /obj/Overlays/AuraTop
							view(6) << "<font color = green>[src.name] changes into their 100% Fourth Form!"
							src.icon_state = ""
							src.icon = 'New race 200% Last Trans.dmi'
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.form_4 = 1
							src.frozen = 0
							src.doing = 0
							src.safe = 0
							return