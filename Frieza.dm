mob/var/frieza_quest_start = 0
mob/var/frieza_quest_complete = 0
mob/var/frieza_quest2_start = 0
mob/var/frieza_quest2_complete = 0
mob/var/namek_kills = 0

mob/NPC/

	Frieza
		name = "{NPC} Frieza"
		icon = 'Changling - Form 1.dmi'
		density = 1
		doing = 0
		safe = 1

		powerlevel = 100

		energy_code = 9980776

		New()
			src.CreateName()

		verb/Talk()
			set src in oview(1)
			set category = null
			switch(input("Frieza: What do you need [usr]?")in list("Convert To Metal(Changling Only)","Do my Quest","Take on My Second Quest","Nothing"))
				if("Do my Quest")
					if(usr.karma == "Evil")
						if(!usr.frieza_quest_start)
							usr << "<font color = white>Frieza:</font> Hmmm what do you want? Nothing? Good, but I have a Order for you!"
							sleep(15)
							switch(alert("Are you Ready?","Quest: Wraith of Frieza","Yes","Not Yet"))
								if("Yes")
									usr.frieza_quest_start = 1
									usr.contents += new/obj/Quests/Frieza/Wraith_of_Frieza
									usr << "<font color = white>Frieza:</font> There's been pesky Namekian's harrasing my troops. Take care of them and i'll see to your reward."
								else
									return
						else
							if(!usr.frieza_quest_complete)
								if(usr.namek_kills >= 3)
									usr.frieza_quest_complete = 1
									usr << "<font color = white>Frieza:</font> Perfect, now Namek will be mine! Hahahaha"
									usr.powerlevel_max += 40000
									usr.ki_max += 30000
									usr.strength_max += 10000
									usr.zenni += 7500

									usr.strength = usr.strength_max


									for(var/obj/Quests/Frieza/Wraith_of_Frieza/Q)
										del(Q)
								else
									usr << "<font color = white>Frieza:</font> Don't come bacxk till you have fixed the problem!"
									return
				if("Take on My Second Quest")
					if(usr.karma == "Evil")
						if(!usr.frieza_quest2_start)
							usr << "<font color = white>Frieza:</font> Hmmm what do you want? Nothing? Good, but I have a Order for you!"
							sleep(15)
							switch(alert("Are you Ready?","Quest: Frieza's Might","Yes","Not Yet"))
								if("Yes")
									usr.frieza_quest2_start = 1
									usr.contents += new/obj/Quests/Frieza/Friezas_Might
									usr << "<font color = white>Frieza:</font> There's been pesky Namekian's harrasing my troops. Take care of them and i'll see to your reward."
								else
									return
						else
							if(!usr.frieza_quest2_complete)
								if(usr.questnamekgoku_kill == 3 && usr.questnamekvegeta_kill == 1 && usr.questnamekgohan_kill == 1)
									usr.frieza_quest2_complete = 1
									usr << "<font color = white>Frieza:</font> Perfect, now Namek will be mine! Hahahaha"
									usr.exp += 2000000
									usr.zenni += 50000
									usr.Level_Up()


									for(var/obj/Quests/Frieza/Friezas_Might/L)
										del(L)
								else
									usr << "<font color = white>Frieza:</font> Don't come bacxk till you have fixed the problem!"
									return

				if("Nothing")
					return

