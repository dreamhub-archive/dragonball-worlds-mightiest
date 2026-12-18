mob/var/learn_DT = 0

mob/NPC/Past_Gohan
	icon = 'npcs.dmi'
	icon_state = "Past Gohan"

	name = "{NPC}Past Gohan"
	density = 1
	safe = 1

	powerlevel = 1000000000

	energy_code = 8876976

	New()
		src.CreateName()

	verb/Teach()
		set category = null
		set src in oview(1)

		if(!usr.learn_DT)
			usr << "<font color = white>Past Gohan:</font> Hello Friend. I have a Interesting Technique if you wish to learn it?"
			sleep(15)
			switch(alert("Do you wish to learn Dark Thorn?","Learn Technique","Yes","No"))

				if("Yes")
					if(usr.level >= 8000 && usr.tp >= 500)
						usr.learn_DT = 1
						usr.tp -= 500
						usr << "<center><font color = white> .:: You learn Dark Thorn ::.</font></center>"
						sleep(20)
						usr << "<font color = white>Past Gohan:</font> You can now use Dark Thorn. Use it for self protection my friiend"
						usr.verbs += new/mob/learn/verb/Dark_Thorn
					else
						usr << "<font color = white>Past Gohan:</font> You aren't quiet ready for my Teaching"
				else
					return
		else
			usr << "<font color = white>Past Gohan:</font> How is your Training [usr.name]?"
			return
