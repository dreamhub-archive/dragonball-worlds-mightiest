mob/NPC/

	Arena_Kid
		name = "{NPC} Arena Kid"
		icon = 'npcs.dmi'
		icon_state = "Kung Fu"
		density = 1
		doing = 0
		safe = 1

		powerlevel = 100

		energy_code = 3317954

		New()
			src.CreateName()

		verb/Talk()
			set src in oview(1)
			set category = null

			if(!usr)return

			var/talk = input("Arena Kid: What do you need, [usr.name]?","") in list ("Send me back","Never Mind")

			switch(talk)

				if("Never Mind")
					return

				if("Send me back")
					usr << "<font color = white>Arena Kid:</white> Very well"
					usr.loc = locate(143,59,1)