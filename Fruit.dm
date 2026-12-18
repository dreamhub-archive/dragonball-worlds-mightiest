obj/Equipment

	Fruit
		name = "Yemma Fruit"
		icon = 'fruit.dmi'
		density = 0

		value = 500
		equiped = 0

		condition = 1
		condition_max = 1

		Click()
			if(src in usr:contents)
				view(6)<< "[usr] has eaten a: [src.name]."
				usr.powerlevel = usr.powerlevel_max
				usr.ki = usr.ki_max
				usr.fatigue = 0
				usr.strength = usr.strength_max
				usr.defence = usr.defence_max
				usr.speed = usr.speed_max
				usr.inven_min -= 1
				del(src)
				return

		verb

			Examine()
				set category = null
				var/examine_sensu = "<body bgcolor=#000000 text=#FFFFFF><table border=0 cellspacing=1 width=250 id=AutoNumber1 height=210><tr><td width=273 colspan=2 height=18><font face=Verdana color=#FF0000>Sensu Bean</font></b></td></tr><tr><td width=96 height=12><font size=1 color=red face=Verdana>Condition:</font></b></td><td width=170 height=12><font size=1><font face=Verdana>[condition]</font></b></font><font size=1 face=Verdana> / [condition_max]</font></b></td></tr><tr><td width=96 height=12><font face=Verdana size=1 color=#FF0000>Trait</font><font size=1 color=red face=Verdana>:</font></b></td><td width=174 height=12><font face=Verdana size=1>Restore PL, Ki and Stamina</font></b></td></tr><tr><td width=96 height=12><font face=Verdana size=1 color=#FF0000>Owner:</font></b></td><td width=174 height=12><font face=Verdana size=1>[usr]</font></b></td></tr><tr><td width=273 colspan=2 height=48><font face=Verdana size=1>These beans are uses to replenish health and energy instantly to an individual. The bean works on anyone, anytime, including on a person who is near death.</font></b></td></tr></table>"
				usr << browse(examine_sensu,"window=Hench;size=300x275;border=0;can_resize=0; can_minimize=0;")

			Pick_Up()
				set src in oview(0)
				set category = null
				if(Move(usr))
					usr << "You have picked up the: <u>[src]</u>."
				else
					usr << "You are unable to pick up the: <u>[src]</u>."

			Drop()
				set category = null
				src.loc = usr.loc
				usr << "You have dropped the: <u>[src]</u>."
