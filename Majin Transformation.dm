mob/var/transforming = 0
mob/proc/Majin_Trans()

	if(src.doing)
		return
	else
		if(!src.form_3)
			if(src.obtain_super_2 && src.powerlevel_max >= 5000000)
				src.transforming = 1
				src.safe = 1
				src.doing = 1
				src.icon_state = "enrage"
				src.frozen = 1
				Quake_Effect(src,duration=50,strength=1)
				sleep(50)

				src.powerlevel *= 5
				src.ki *= 5
				src.strength *= 5
				src.defence *= 5

				src.speed = 2.3

				src.overlays += small_red_elec

				view(6) << "<font color = #FF3DA6>The ground around [src.name] shakes and cracks as they Morph into their Fourth Form"
				src.icon_state = ""
				src.icon = 'MajinForm5.dmi'
				new/obj/techs/Overlays/Crater_Center(src.loc)
				src.form_3 = 1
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
			if(!src.form_4)
				if(src.eats >= 400 && src.powerlevel_max >= 40000000 && src.level >= 1150)
					switch(alert("Are your sure you want to transform?","Permanent Transformation","Yes","No"))
						if("Yes")
							if(src.transforming)
								return
							if(src.form_4)
								return
							src.transforming = 1
							src.form_4 = 1
							src.safe = 1
							src.doing = 1
							flick("kid trans",src)
							src.frozen = 1
							Quake_Effect(src,duration=100,strength=1)
							sleep(100)

							src.powerlevel_max *= 3
							src.ki_max *= 3
							src.strength_max *= 3
							src.defence_max *= 3

							src.speed = 1.6
							src.speed_max = 1.6

							src.powerlevel = src.powerlevel_max
							src.ki = src.ki_max
							src.strength = src.strength_max
							src.defence = src.defence_max

							src.overlays -= small_red_elec
							src.overlays += big_red_elec

							view(6) << "<font color = #FF3DA6>[src.name] screams out as the ground shakes and cracks as they Morph into their Final Form!"
							src.icon_state = ""
							src.icon = 'MajinForm5.dmi'
							new/obj/techs/Overlays/Crater_Center(src.loc)

							src.frozen = 0
							src.doing = 0
							src.safe = 0
							src.transforming = 0
							src.contents -= new/obj/Techniques/Majin/Absorb
							src.underlays -= aura
							src.underlays += aura_ultimate
							src.overlays += new /obj/Overlays/AuraTop
							spawn(25) src.underlays -= aura_ultimate
							spawn(25) src.overlays -= new /obj/Overlays/AuraTop
							return
						if("No")
							return