mob/var/chicken_quest_start = 0
mob/var/chicken_quest_complete = 0
mob/var/chicken_caught

mob
	NPC

		Goz

			name = "{NPC} Goz"
			icon = 'goz.dmi'
			icon_state = ""
			density = 1
			safe = 1
			powerlevel = 2.14748e+030
			powerlevel_max = 2.14748e+030
			it_lock = 1

			powerlevel = 100

			New()
				src.CreateName()


			verb
				Talk()
					set src in oview(1)
					if(!usr.chicken_quest_start)
						usr << "<font color = white>Goz:</font> Hello [usr.name]! I require your assistance, can you lend it?"
						sleep(15)
						switch(alert("You able to help me out?","Quest: Hungry!","Yes","Send me back to Snakeway","Not at the Moment"))
							if("Yes")
								usr.chicken_quest_start = 1
								usr << "<font color = white>Goz:</font> Awesome! I'm really hungry..."
								usr << "<font color = white>Goz:</font> If you could catch one for me, I will make it worth your while!"
							else
								usr << "<font color = white>Goz:</font> Ohh, ok. I will have to find some other person then."
								return
					else
						if(!usr.chicken_quest_complete)
							if(usr.chicken_caught == 1)
								usr << "<font color = white>Goz:</font> Thanks for that [usr.name]! Now I feel full!"
								usr.chicken_quest_complete = 1
								var/pboost = (300 * usr.level)
								usr.powerlevel_max += pboost
								usr.ki_max += pboost
								usr.strength_max += pboost
								usr.defence_max += pboost
								usr << "You gain [pboost] Powerlevel!"
								usr << "You gain [pboost] Ki!"
								usr << "You gain [pboost] Strength!"
								usr << "You gain [pboost] Defense!"
								usr.verbs += new/mob/learn/shayvguy/verb/Dimension_Shatter
								usr.learn_dimension_shatter = 1
								usr << "<font color = white>You learn -- Dimension Shatter --"
								usr.strength = src.strength_max
								usr.defence = src.defence_max

						else
							if(usr.level >= 200 && usr.karma == "Evil")
								if(usr.learn_DB == 0)
									usr << "<font color = white>Goz:</font> Greetings [usr.name]. I have something you may wish to learn..."
									if(usr.tp >= 10)
										usr.learn_DB = 1
										usr.tp -= 10
										usr << "<font color = white>Goz:</font> Awesome! You have enough points to learn this move!"
										sleep(10)
										usr << "<center><font color=white>..:: You learned Death Ball! ::..</center></font>"
										usr.verbs += new/mob/learn/verb/Death_Ball
									else
										usr << "<font color=white>Goz:</font> Come back with  10 training points and I will teach you this technique!"
										return
								else
									usr << "<font color=white>Goz:</font> i have nothing else to teach you."
							else
								usr << "<font color=white>Goz:</font> Come back when you are stronger and are Evil."
								return

								if("Not at the Moment")
									return


								if("Send me back to Snakeway")
									usr << "<font color = white>Goz:</font> Alright, Alright... Just because you talked us into it... Go back to snakeway."
									usr.loc = locate(44,25,3)

