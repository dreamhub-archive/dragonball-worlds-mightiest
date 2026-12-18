mob/var/unlock2 = 0

mob/NPC/

	Yadrat_King
		name = "{NPC} Yadrat King"
		icon = 'Kingyadrat.dmi'
		density = 1
		doing = 0
		safe = 1

		powerlevel = 100

		energy_code = 2797876

		New()
			src.CreateName()

		verb/Talk()
			set src in oview(1)
			set category = null
			switch(input("Yadrat King: What do you need [usr]?")in list("Hidden Power Release","Nothing"))
				if("Hidden Power Release")
					if(!usr.unlock2)
						usr.unlock2 = 1
						usr << "<font color = white>Yadrat King:</font> Hmm, I sense a power deep within your soul. Let me unlock it.."
						sleep(50)
						usr << "<font color = white>You feel the Yadrat King release your hidden power!"
						sleep(50)
						usr << "<font color = white>Yadrat King:</white> There, do you feel stronger [usr.name]?"
						usr.powerlevel_max += 50000
						usr.ki_max += 37500
						usr.strength_max += 33500
						usr.defence_max += 33500

						usr.strength = usr.strength_max
						usr.defence = usr.defence_max
						return
					else
						usr << "<font color = white>Yadrat King:</font> Sorry [usr.name] I can only release your energy once."
						return