mob/proc/Bio_Warrior_Trans()

	if(src.doing)
		return
	else
		if(!src.form_1)
			if(src.powerlevel_max >= 5000000  && src.level >= 3000)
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

						view(6) << "<font color = green>[src.name] feels the pride within him grow and becomes a Engranged Bio Warrior Form!"
						src.icon_state = ""
						src.icon = 'Warrior1.dmi'
						new/obj/techs/Overlays/Crater_Small(src.loc)

						src.form_1 = 1
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						src.transforming = 0
						src.underlays -= aura
						src.underlays += ssj_aura
						spawn(25) src.underlays -= ssj_aura
						return
					if("No")
						return

		else
			if(!src.form_2)
				if(src.powerlevel_max >= 15000000  && src.level >= 5000)
					switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","No"))
						if("Yes")
							if(src.transforming)
								return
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
							src.overlays += small_blue_elec

							view(6) << "<font color = green>[src.name] Controls his power and conentrates it exploding with power as he becomes his Ascended  Super Bio Warrior Form!"
							src.icon_state = ""
							src.icon = 'Warrior2.dmi'
							new/obj/techs/Overlays/Crater_Center(src.loc)
							src.form_2 = 1
							src.frozen = 0
							src.doing = 0
							src.safe = 0
							src.transforming = 0
							src.underlays -= aura
							src.underlays += ssj_aura
							spawn(25) src.underlays -= ssj_aura
							return
						if("No")
							return
			else
				if(!src.form_3)
					if(src.powerlevel_max >= 25000000)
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

						src.speed = 0.3

						src.overlays += mystic_elec

						view(6) << "<font color = green>[src.name] Increases his power like he never has before and reaches his final form Ultimate Bio Warrior Form!"
						src.icon_state = ""
						src.icon = 'Warrior3.dmi'
						new/obj/techs/Overlays/Crater_Center(src.loc)
						src.underlays -= aura
						src.underlays += ssj_aura
						spawn(25) src.underlays -= ssj_aura
						src.form_3 = 1
						src.frozen = 0
						src.doing = 0
						src.safe = 0
						return



