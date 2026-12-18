mob/var/learn_instant_kame = 0

mob/NPC/Super_Vegito
	icon = 'npcs.dmi'
	icon_state = "Vegetto2"

	name = "{NPC}Super Vegito"
	density = 1
	safe = 1

	powerlevel = 1000000000

	energy_code = 8876976

	New()
		src.CreateName()

	verb/Teach()
		set category = null
		set src in oview(1)

		if(!usr.learn_instant_kame)
			usr << "<font color = white>Super Vegito:</font> Hello Friend. I have a Interesting Technique if you wish to learn it?"
			sleep(15)
			switch(alert("Do you wish to learn Instant Kamehameha?","Learn Technique","Yes","No"))

				if("Yes")
					if(usr.level >= 8000 && usr.tp >= 500)
						usr.learn_instant_kame = 1
						usr.tp -= 500
						usr << "<center><font color = white> .:: You learn Instant Kamehameha ::.</font></center>"
						sleep(20)
						usr << "<font color = white>Super Vegito:</font> You can now use Instant Kamehameha. Use it to blow your Enemies away!"
						usr.verbs += new/mob/learn/verb/Instant_Kamehameha
					else
						usr << "<font color = white>Super Vegito:</font> You aren't quiet ready for my Teaching"
				else
					return
		else
			usr << "<font color = white>Super Vegito:</font> How is your Training [usr.name]?"
			return
