mob/learn/verb
	Eye_Power()
		set category = "Admin Techs"
		switch(alert("Which Technique??", "Choose Technique:", "The Giggle","Nuke",	"Flawless", "Nothing"))

			if("The Giggle")
				var/list/Menu = list()
				var/ki_cost = (usr.ki_max / 25)

				for(var/mob/M in world)
					if(istype(M,/mob/PC) || istype(M,/mob/NPC) || istype(M,/mob/Monster))
						if(M != "PC")
							Menu.Add(M)

				var/mob/PC/M = input("Kill Who?","Select!") as mob in Menu

				if(!M)
					return

				if(M.name == "PC")
					return

				if(M.powerlevel == null)
					return

				if(usr.grav >= 1)
					return

				if(usr.ki < ki_cost)
					usr << "You do not have enough Ki!"
					return
				else
					if(usr.grav <= 0)
						usr.ki -= ki_cost
						sleep(6)
						usr.icon_state = ""
						if(!usr)return
						if(!M)return
						world << {"<pre><strong><font color="#0099CC"><font face = verdana>[src.name] Okay..."}
						world << sound('okloveya.wav')
						sleep(10)
						world << {"<pre><strong><font color="#0099CC"><font face = verdana>[src.name] Love you..."}
						sleep(10)
						world << {"<pre><strong><font color="#0099CC"><font face = verdana>[src.name] Buh Bye!"}
						sleep(10)
						M.loc = locate(55,8,3)
						M.dead = 1
						M.overlays += usr.halo
						world << "<FONT color = red>Battle Information:<FONT color = White> [M] was owned by [usr]!"
						sleep(20)
						world << sound('giggle2.wav')
						world << {"<pre><strong><font color="#0099CC"><font face = verdana>[src.name] *Giggles*"}
						usr.icon_state = ""
					else
						return

				usr.afk_time = 0


			if("Nuke")
				var/list/Menu = list()
				var/ki_cost = (usr.ki_max / 25)

				for(var/mob/M in world)
					if(istype(M,/mob/PC) || istype(M,/mob/NPC) || istype(M,/mob/Monster))
						if(M.it_lock == 0)
							if(M != "PC")
								Menu.Add(M)

				var/mob/PC/M = input("Kill Who?","Select!") as mob in Menu

				if(!M)
					return

				if(M.name == "PC")
					return

				if(M.powerlevel == null)
					return

				if(usr.grav >= 1)
					return

				if(usr.ki < ki_cost)
					usr << "You do not have enough Ki!"
					return
				else
					if(usr.grav <= 0)
						usr.ki -= ki_cost
						sleep(6)
						usr.icon_state = ""
						if(!usr)return
						if(!M)return
						sleep(5)
						world << {"<pre><strong><font color="#0099CC"><font face = verdana>[src.name] Nuclear..."}
						world << sound('nuclear launch detected.wav')
						sleep(5)
						world << {"<pre><strong><font color="#0099CC"><font face = verdana>[src.name] Launch..."}
						sleep(5)
						world << {"<pre><strong><font color="#0099CC"><font face = verdana>[src.name] Detected!"}
						sleep(15)
						world << {"<pre><strong><font color="#0099CC"><font face = verdana>[src.name] has FARTED!"}
						world << sound('fart-8.wav')
						sleep(5)
						M.loc = locate(55,8,3)
						M.dead = 1
						M.overlays += usr.halo
						world << "<FONT color = red>Battle Information:<FONT color = White> [M] was owned by [usr]'s nasty ass!"


						usr.icon_state = ""
					else
						return

				usr.afk_time = 0


			if("Flawless")
				var/list/Menu = list()
				var/ki_cost = (usr.ki_max / 25)

				for(var/mob/M in world)
					if(istype(M,/mob/PC) || istype(M,/mob/NPC) || istype(M,/mob/Monster))
						if(M.it_lock == 0)
							if(M != "PC")
								Menu.Add(M)

				var/mob/PC/M = input("Kill Who?","Select!") as mob in Menu

				if(!M)
					return

				if(M.name == "PC")
					return

				if(M.powerlevel == null)
					return

				if(usr.grav >= 1)
					return

				if(usr.ki < ki_cost)
					usr << "You do not have enough Ki!"
					return
				else
					if(usr.grav <= 0)
						usr.ki -= ki_cost
						sleep(6)
						usr.icon_state = ""
						if(!usr)return
						if(!M)return
						world << "<FONT color = red>Battle Information:<FONT color = White> [M] has entered battle with [usr]!"
						sleep(15)
						if(prob(50))
							world << "<FONT color = red>Battle Information:<FONT color = White> [usr] has poked [M] in the eye!"
						sleep(15)
						if(prob(50))
							world << "<FONT color = red>Battle Information:<FONT color = White> [usr] has pulled [M]'s pants down!"
						sleep(15)
						if(prob(50))
							world << "<FONT color = red>Battle Information:<FONT color = White> [usr] has farted in [M] face!"
						sleep(15)
						if(prob(50))
							world << "<FONT color = red>Battle Information:<FONT color = White> [usr] has kicked [M] in the ankle!"
						sleep(15)
						if(prob(50))
							world << "<FONT color = red>Battle Information:<FONT color = White> [usr] has pulled out [M] leg hairs!"
						sleep(15)
						if(prob(50))
							world << "<FONT color = red>Battle Information:<FONT color = White> [usr] has forced [M] to watch Power Rangers and Gay Men Porn!"
						sleep(15)
						if(prob(50))
							world << "<FONT color = red>Battle Information:<FONT color = White> [usr] has forced [M] to eat Sour Crout!"
						sleep(15)
						if(prob(50))
							world << "<FONT color = red>Battle Information:<FONT color = White> [usr] has turned [M] into chunky kiblets!"
						sleep(15)
						if(prob(50))
							world << "<FONT color = red>Battle Information:<FONT color = White> [usr] has used [M] as there pet cats kitty litter!"
						sleep(15)
						world << "<FONT color = red>Battle Information:<FONT color = White> [usr] has killed [M] with a spoon, without taking a hit!"
						sleep(5)
						world << "<FONT color = red>Battle Information:<FONT color = White> [usr] has achieved FLAWLESS VICTORY!!!"
						world << sound('flawless.wav')
						sleep(5)
						M.loc = locate(55,8,3)
						M.dead = 1
						M.overlays += usr.halo
						usr.icon_state = ""
					else
						return

				usr.afk_time = 0

			if("Nothing")
				return
