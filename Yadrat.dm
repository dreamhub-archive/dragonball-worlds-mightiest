mob/NPC/

	Yadrat_Prince
		name = "{NPC} Yadrat Prince"
		icon = 'Yardrats.dmi'
		density = 1
		doing = 0
		safe = 1

		powerlevel = 100

		energy_code = 2290876

		New()
			src.CreateName()

		verb
			Talk()
				set src in oview(1)
				set category = null
				switch(input("Yadrat: What do you need [usr]?")in list("Learn IT","How do you know english?","Nothing"))
					if("Learn IT")
						if(usr.karma == "Evil" || usr.karma == "Good")
							if(!usr.goku_quest_start)
								usr << "<font color = white>Yadrat:</font> Our friend Goku has gone back to Earth, ask him to teach you. I am very busy so I cannot show you."
							else
								if(!usr.goku_quest_complete)
									if(usr.brolly_kill >= 1)
										usr.goku_quest_complete = 1
										usr << "<font color = white>Yadrat:</font> You have instant transmission already!"
										if(usr.race == "Android")
											usr << "<font color=white>Yadrat:</font> I can not teach Instant Transmission to you."
					if("How do you know english?")
						usr << "<font color = white>Yadrat: </font>Goku has taught our whole clan english. Tell him I said hello."
					if("Nothing")
						return
