mob
	NPC

		Tapion

			name = "{NPC} Tapion"
			icon = 'npcs.dmi'
			icon_state = "Tapion"
			density = 1
			safe = 1

			powerlevel = 100

			energy_code = 3457651

			New()
				src.CreateName()

			verb/Talk()
				set src in oview(1)
				set category = null
				if(usr.learn_Solar_Flare == 0)
					if(usr.level >= 500 && usr.tp >= 500)
						usr.tp -= 500
						usr.learn_Solar_Flare = 1
						usr << "<font color = white>Tapion:</font> Here is a neat Trick!"
						sleep(20)
						usr << "<center><font color = white> .:: You learn Eye Beam ::.</font></center>"
						sleep(20)
						usr << "<font color = white>Tapion:</white> Use the Eye Beam Wisely [usr.name]"
						usr.verbs += new/mob/learn/Majin/verb/Solar_Flare()
						return
					else
						usr << "<font color = white>Tapion:</font> You aren't ready for my Teachings..."
				else
					usr << "<font color = white>Tapion:</font> Use the Eye Beam Technique Wisely [usr.name]!"
					return

				usr.afk_time = 0