mob/var/egg_quest_start = 0
mob/var/found_egg = 0
mob/var/egg_quest_complete = 0

mob
	NPC

		ChiChi

			name = "{NPC} ChiChi"
			icon = 'ChiChi.dmi'
			icon_state = ""
			density = 1
			safe = 1
			powerlevel = 2.14748e+030
			powerlevel_max = 2.14748e+030

			powerlevel = 100

			New()
				src.CreateName()
			verb
				Talk()
					set src in oview(1)
					if(!usr.egg_quest_start)
						usr << "<font color = white>ChiChi:</font> Hello [usr.name]! I require your assistance, can you lend it. Or Should I Have Goku kill You?"
						sleep(15)
						switch(alert("You able to help me out?","Quest: Eggtastic!","Yes","Not at the Moment"))
							if("Yes")
								usr.egg_quest_start = 1
								usr << "<font color = white>ChiChi:</font> Awesome!"
								usr << "<font color = white>ChiChi:</font> If you could find me an egg, I shall make it worth your while. You Know Me In a Thong And All, You Want Me Dont You Baby?!"
							else
								usr << "<font color = white>ChiChi:</font> Ohh, ok. I will have to find some other person to get my egg then. And No Pussy For You Virgin Nerd!"
								return
					else
						if(!usr.egg_quest_complete)
							if(usr.found_egg == 1)
								usr << "<font color = white>ChiChi:</font> Thank you for finding my egg! Now Smack My Ass Baby And Lick My Pussy!"
								usr.egg_quest_complete = 1
								var/pboost = (4000 * usr.level)
								usr.powerlevel_max += pboost
								usr.ki_max += pboost
								usr.strength_max += pboost
								usr.defence_max += pboost
								usr << "You gain [pboost] Powerlevel!"
								usr << "You gain [pboost] Ki!"
								usr << "You gain [pboost] Strength!"
								usr << "You gain [pboost] Defense!"
								usr.verbs += new/mob/learn/shayvguy/verb/Acid_Hail
								usr << "<font color = green>You learn -- Acid Hail --"
								usr.learn_acid_hail = 1
								usr.strength = usr.strength_max
								usr.defence = usr.defence_max

						else
							usr << "<font color = white>ChiChi:</font> Thanks again for finding me an Egg! Next Time I'll Suck You Up Baby"
							return