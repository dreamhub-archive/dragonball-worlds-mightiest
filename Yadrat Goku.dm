mob/var/goku_quest_start = 0
mob/var/goku_quest_complete = 0
mob/var/brolly_kill = 0
mob/var/learn_it = 0

mob/NPC/

	Yadrat_Goku
		name = "{NPC} Yadrat Goku"
		icon = 'npcs.dmi'
		icon_state = "Yardrat Goku"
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
				switch(input("Yadrat Goku: What do you need [usr]?")in list("Quest"))
					if("Quest")
						if(usr.karma == "Evil" || usr.karma == "Good")
							if(!usr.goku_quest_start)
								usr << "<font color = white>Yadrat Goku:</font> Hey [usr.name] I got a job for you, if your up for it!"
								sleep(10)
								switch(alert("Are you Ready?","Quest: Legendary Saiyan","Yes","Not Yet"))
									if("Yes")
										usr.goku_quest_start = 1
										usr.contents += new/obj/Quests/Goku/Legendary_Saiyan
										usr << "<font color = white>Yadrat Goku:</font> King Kai told me there is an evil force attacking Planet Namek, could go there and take care of it."
									else
										return
							else
								if(!usr.goku_quest_complete)
									if(usr.brolly_kill >= 1)
										usr.goku_quest_complete = 1
										usr << "<font color = white>Yadrat Goku:</font> Thanks [usr.name] for taking care of that for me. Here take this armor and I shall teach you my specail Technique"
										sleep(20)
										usr.contents += new/obj/Equipment/Chest/Hench_Battle_Armor
										usr << "<font color=white><center>..:: You've obtained Hench Battle Armor ::..</center></font>"
										sleep(15)
										if(usr.race == "Android")
											usr << "I can not teach Instant Transmission to you."
										else
											usr << "<center><font color = white> .:: You learn to Instantly Transmit  ::.</font></center></center>"
											usr.verbs += new/mob/learn/verb/Instant_Transmission
											usr.learn_it = 1
											usr.zenni += 50000
											for(var/obj/Quests/Goku/Legendary_Saiyan/Q)
												del(Q)
									else
										usr << "<font color = white>Yadrat Goku:</font> Can you please go to Namek fast and check whats going on!"
										return

									if("No")
										return