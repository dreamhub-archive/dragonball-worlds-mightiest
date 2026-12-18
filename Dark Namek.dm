mob/proc/Dark_Namek_Trans()

	if(src.doing)
		return
	if(src.KO)
		return
	if(src.transforming)
		return
	else
		if(src.form_1 == 0)
			if(src.powerlevel_max >= 2500000  && src.level >= 750)
				switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","Cancel"))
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

						src.powerlevel_max *= 5
						src.ki_max *= 5
						src.strength_max *= 5
						src.defence_max *= 5

						src.speed = 3.2
						src.speed_max = 3.2

						src.powerlevel = src.powerlevel_max
						src.ki = src.ki_max
						src.strength = src.strength_max
						src.defence = src.defence_max

						view(6) << "<font color = green>[src.name] begins to transform into the Sacred Super Namek!"
						src.icon_state = ""
						src.icon = 'DarkNamek - Normal.dmi'
						new/obj/techs/Overlays/Crater_Small(src.loc)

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
		else
			if(src.form_2 == 0)
				if(src.powerlevel_max >= 5000000  && src.level >= 2000)
					switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","Cancel"))
						if("Yes")
							if(src.transforming)
								return
							if(src.form_2)
								return
							src.form_2 = 1
							src.transforming = 1
							src.safe = 1
							src.doing = 1
							src.icon_state = "enrage"
							src.frozen = 1
							Quake_Effect(src,duration=50,strength=1)
							sleep(50)

							src.powerlevel_max *= 5
							src.ki_max *= 5
							src.strength_max *= 5
							src.defence_max *= 5


							src.speed = 2
							src.speed_max = 2

							src.powerlevel = src.powerlevel_max
							src.ki = src.ki_max
							src.strength = src.strength_max
							src.defence = src.defence_max

							view(6) << "<font color = green>[src.name] begins to transform into the sacred Super Namek 2!"
							src.icon_state = ""
							src.icon = 'DarkNamek - Normal.dmi'
							new/obj/techs/Overlays/Crater_Center(src.loc)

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
			else
				if(src.form_3 == 0)
					if(src.powerlevel_max >= 15000000  && src.level >= 4000)
						switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","Cancel"))
							if("Yes")
								if(src.transforming)
									return
								if(src.form_3)
									return
								src.safe = 1
								src.form_3 = 1
								src.doing = 1
								src.transforming = 1
								src.icon_state = "enrage"
								src.frozen = 1
								Quake_Effect(src,duration=50,strength=1)
								sleep(50)

								src.powerlevel = src.powerlevel_max
								src.ki = src.ki_max
								src.strength = src.strength_max
								src.defence = src.defence_max

								src.powerlevel_max *= 5
								src.ki_max *= 5
								src.strength_max *= 5
								src.defence_max *= 5

								src.speed = 0.3
								src.speed_max = 0.3

								src.powerlevel = src.powerlevel_max
								src.ki = src.ki_max
								src.strength = src.strength_max
								src.defence = src.defence_max

								view(6) << "<font color = green>[src.name] unleashes all there dark power and turns into Ascended Super Namek!"
								src.icon_state = ""
								src.icon = 'DarkNamek - Super.dmi'
								new/obj/techs/Overlays/Crater_Center(src.loc)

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