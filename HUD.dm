

mob


	proc
		updateHealth()
			var/percent=round(src.powerlevel/src.powerlevel_max*100,10)
			if(percent>200) percent = 101
			else if(percent>100) percent=100
			if(percent<0) percent=0
			for(var/obj/hudMeters/o in src.client.screen)
				o.icon_state=num2text(percent)
			spawn(10)
				src.updateHealth()

		updateki()
			var/percent2=round(src.ki/src.ki_max*100,10)
			if(percent2>200) percent2 = 101
			else if(percent2>100) percent2=100

			if(percent2<0) percent2=0
			for(var/obj/kimeters/o in src.client.screen)
				o.icon_state=num2text(percent2)
			spawn(10)
				src.updateki()

		updateexp()
			var/percent3=round(src.exp/src.tnl*100,10)
			if(percent3>100) percent3=100

			if(percent3<0) percent3=0
			for(var/obj/expmeters/o in src.client.screen)
				o.icon_state=num2text(percent3)
			spawn(10)
				src.updateexp()

		updatefatigue()
			var/percent4=round(src.fatigue/src.fatigue_max*100,10)
			if(percent4>200) percent4 = 101
			else if(percent4>100) percent4=100
			if(percent4<0) percent4=0
			for(var/obj/fatigueMeters/o in src.client.screen)
				o.icon_state=num2text(percent4)
			spawn(10)
				src.updatefatigue()


obj
	hudMeters
		health_01
			icon='meter_01.dmi'
			icon_state="0"
			layer = 100
			New(client/c)
				screen_loc="8,18"
				c.screen+=src
		health_02
			icon='meter_02.dmi'
			icon_state="0"
			layer = 100
			New(client/c)
				screen_loc="9,18"
				c.screen+=src

	fatigueMeters
		fatigue_01
			icon='fatigue_01.dmi'
			icon_state="0"
			layer = 100
			New(client/c)
				screen_loc="14,18"
				c.screen+=src
		fatigue_02
			icon='fatigue_02.dmi'
			icon_state="0"
			layer = 100
			New(client/c)
				screen_loc="15,18"
				c.screen+=src

	kimeters
		ki_01
			icon='Ki hud.dmi'
			icon_state="0"
			layer = 100
			New(client/c)
				screen_loc="11,18"
				c.screen+=src
		ki_02
			icon='Ki hud2.dmi'
			icon_state="0"
			layer = 100
			New(client/c)
				screen_loc="10,18"
				c.screen+=src
	expmeters

		exp_01
			icon='Exp1.dmi'
			icon_state="0"
			layer = 100
			New(client/c)
				screen_loc="12,18"
				c.screen+=src
		exp_02
			icon='Exp2.dmi'
			icon_state="0"
			layer = 100
			New(client/c)
				screen_loc="13,18"
				c.screen+=src







