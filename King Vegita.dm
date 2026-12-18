
mob
	NPC
		King_Vegeta
			name = "{NPC} King Vegeta"
			icon = 'King Vegeta.dmi'
			density = 1
			doing = 0
			safe = 1

			powerlevel = 100

			energy_code = 4895754

			New()
				src.CreateName()

			verb/Kneal()
				set src in oview(1)
				set category = null

				if(usr.race == "Saiyan" || usr.race == "Half Saiyan")
					switch(input("What do you need, my young saiyan?") in list("Learn Skill","Nothing"))
						if("Learn Skill")
							if(usr.level >= 750)
								if(!usr.learn_galick_gun)
									usr << "<font color = white>King Vegeta:</font> Welcome saiyan. I've got a powerful move to teach you if you prove you are a true saiyan?"
									if(usr.tp >= 15)
										usr.tp -= 15
										usr << "<font color = white>King Vegeta:</font> Great! You have enough points to learn this move!"
										sleep(10)
										usr << "<center><font color=white>..:: You learned Galick Gun ::..</center></font>"
										usr.verbs += new/mob/learn/verb/Galick_Gun
										usr.learn_galick_gun = 1
										usr << "Galick gun is a one time use attack. After you log out, it will disappear from your abilities."
									else
										usr << "<font color=white>King Vegeta:</font> Come back with 15 training points, young saiyan, and I will teach you this technique!"
										return
								else
									usr << "<font color=white>King Vegeta:</font> I have nothing else to teach you."
							else
								usr << "<font color=white>King Vegeta:</font> You are not strong enough to learn my technique."
								return
				else
					usr << "<font color = white>King Vegeta: </font>Your are not a saiyan, you pathetic low-class being! Leave this planet at once!"
					return
mob
	NPC
		Brolly
			name = "{NPC} Brolly"
			icon = 'npcs.dmi'
			icon_state = "Brolly"
			density=1
			doing = 0
			safe=1

			powerlevel = 100

			energy_code = 4756361

			New()
				src.CreateName()

			verb/Examine()
				set src in oview(1)
				set category = null

				usr << "<font color=white>Brolly: </font>..."
				return