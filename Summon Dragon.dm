mob/proc/Summon_Dragon()

	if(src.wishes < 5)
		if(src.e_db_1 && src.e_db_2 && src.e_db_3 && src.e_db_4 && src.e_db_5 && src.e_db_6 && src.e_db_7)
			for(var/obj/Dragonballs/O in src)
				del O

			src.e_db_1 = 0
			src.e_db_2 = 0
			src.e_db_3 = 0
			src.e_db_4 = 0
			src.e_db_5 = 0
			src.e_db_6 = 0
			src.e_db_7 = 0

			world << "<font color = green>The Sky Darkens on Earth as Shenron is summoned!</font>"
			world << sound('makewish1.wav')
			src << browse('Shenron.jpg',"display=0")
			src << browse("<body bgcolor=\"black\"><center><img src=Shenron.jpg><p><font color = \"yellow\" size = 4>You Have Summoned Shenron! </center>")
			sleep(30)

			switch(input("What is your wish?", "", text) in list ("Kill a single player(Free Wish)","Ultimate Wish","Zenni","Level","Power","Training Points","Ki","Strength","Defense","Good Karma(Free Wish)","Evil Karma(Free Wish)"))

				if("Evil Karma(Free Wish)")
					src.karma = "Evil"
					src.karma_rating = 50
					alert("Shenron: Your wish has been granted!")
					src << browse("")
					world << "<font color = green>The sky turns to it's normal color as Shenron grants the wish and departs from Earth!</font>"
					view() << sound('grantwish.wav')
					world.SetMedal("Rise great dragon",usr)
					spawn(9000) world.dragonball_loader()

				if("Good Karma(Free Wish)")
					src.karma = "Good"
					src.karma_rating = 50
					alert("Shenron: Your wish has been granted!")
					src << browse("")
					world << "<font color = green>The sky turns to it's normal color as Shenron grants the wish and departs from Earth!</font>"
					view() << sound('grantwish.wav')
					world.SetMedal("Rise great dragon",usr)
					spawn(9000) world.dragonball_loader()

				if("Zenni")
					src.zenni += 10000000
					src.wishes ++
					alert("Shenron: Your wish has been granted!")
					src << browse("")
					world << "<font color = green>The sky turns to it's normal color as Shenron grants the wish and departs from Earth!</font>"
					view() << sound('grantwish.wav')
					world.SetMedal("Rise great dragon",usr)
					spawn(9000) world.dragonball_loader()

				if("Training Points")
					var/pboost = (300 * usr.level)
					src << browse("")
					world << "<font color = gray>The sky calms as Shenron departs!</font>"
					view() << sound('grantwish.wav')
					src.wishes ++
					src.tp += pboost
					world.SetMedal("Rise great dragon",usr)
					src << "<font color=white>Shenron: </font>You gained <font color =white>[pboost]</font> Training Points!"
					spawn(14000) world.dragonball_loaderm()
					alert("Shenron: Your wish has been granted!")

				if("Power")
					var/pboost = (700 * usr.level)
					src.wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Shenron departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					view() << sound('grantwish.wav')
					world.SetMedal("Rise great dragon",usr)
					src << "<font color=white>Shenron: </font>You gained <font color =white>[pboost]</font> power!"
					src.powerlevel_max += pboost
					alert("Shenron: Your wish has been granted!")

				if("Ki")
					var/pboost = (700 * usr.level)
					src.wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Shenron departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					world.SetMedal("Rise great dragon",usr)
					view() << sound('grantwish.wav')
					src << "<font color=white>Shenron: </font>You gained <font color =white>[pboost]</font> KI!"
					src.ki_max += pboost
					alert("Shenron: Your wish has been granted!")

				if("Strength")
					var/pboost = (700 * usr.level)
					src.wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Shenron departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					world.SetMedal("Rise great dragon",usr)
					view() << sound('grantwish.wav')
					src << "<font color=white>Shenron: </font>You gained <font color =white>[pboost]</font> Strength!"
					src.strength_max += pboost
					alert("Shenron: Your wish has been granted!")

				if("Defense")
					var/pboost = (700 * usr.level)
					src.wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Shenron departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					world.SetMedal("Rise great dragon",usr)
					view() << sound('grantwish.wav')
					src << "<font color=white>Shenron: </font>You gained <font color =white>[pboost]</font> Defense!"
					src.defence_max += pboost
					alert("Shenron: Your wish has been granted!")

				if("Ultimate Wish")
					if(prob(50))
						src.wishes ++
						src << browse("")
						world << "<font color = green>The sky turns to it's normal color as Shenron grants the wish and departs from Earth!</font>"
						spawn(9000) world.dragonball_loader()
						world.SetMedal("Rise great dragon",usr)
						src.wishes += 1
						view() << sound('grantwish.wav')
						if(src.wishes < 0)
							src.wishes += 1
					else
						src.wishes ++
						src << browse("")
						world << "<font color = green>The sky turns to it's normal color as Shenron grants the wish and departs from Earth!</font>"
						spawn(9000) world.dragonball_loader()
						world.SetMedal("Rise great dragon",usr)
						src.wishes -= 1
						view() << sound('grantwish.wav')
						if(src.wishes < 0)
							src.wishes = 0


				if("Kill a single player(Free Wish)")
					var/list/Menu = list()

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

					else
						if(usr.grav <= 0)
							sleep(6)
							usr.icon_state = "enrage"
							if(!usr)return
							if(!M)return
							world << "<font color = red>[M] Has been wished to die by [usr]!</font>"
							sleep(60)
							M.loc = locate(55,8,3)
							M.dead = 1
							M.overlays += usr.halo
							world << "<FONT color = red>Dragon ball Information:<FONT color = White> [M] was owned by [usr]!"
							world.SetMedal("Rise great dragon",usr)
							sleep(10)
							usr.icon_state = ""
							alert("Shenron: Your wish has been granted!")
							view() << sound('grantwish.wav')
							world << "<font color = green>The sky turns to it's normal color as the Shenron grants the wish and departs from Earth!</font>"
							spawn(9000) world.dragonball_loader()



	else
		if(src.e_db_1 && src.e_db_2 && src.e_db_3 && src.e_db_4 && src.e_db_5 && src.e_db_6 && src.e_db_7)
			for(var/obj/Dragonballs/O in src)
				del O

			src.e_db_1 = 0
			src.e_db_2 = 0
			src.e_db_3 = 0
			src.e_db_4 = 0
			src.e_db_5 = 0
			src.e_db_6 = 0
			src.e_db_7 = 0

			world << "<font color = green>The Sky Darkens on Earth as Shenron is summoned!</font>"
			world << sound('makewish1.wav')
			world.SetMedal("Rise great dragon",usr)
			src << browse('Shenron.jpg',"display=0")
			src << browse("<body bgcolor=\"black\"><center><img src=Shenron.jpg><p><font color = \"yellow\" size = 4>You Have Summoned Shenron! </center>")
			sleep(30)

			switch(input("What is your wish?", "", text) in list ("Kill a single player(Free Wish)","Good Karma(Free Wish)","Evil Karma(Free Wish)","Nothing"))


				if("Good Karma(Free Wish)")
					src.karma = "Good"
					src.karma_rating = 50
					alert("Shenron: Your wish has been granted!")
					src << browse("")
					world << "<font color = green>The sky turns to it's normal color as Shenron grants the wish and departs from Earth!</font>"
					view() << sound('grantwish.wav')
					world.SetMedal("Rise great dragon",usr)
					spawn(9000) world.dragonball_loader()

				if("Evil Karma(Free Wish)")
					src.karma = "Evil"
					src.karma_rating = 50
					alert("Shenron: Your wish has been granted!")
					src << browse("")
					world << "<font color = green>The sky turns to it's normal color as Shenron grants the wish and departs from Earth!</font>"
					view() << sound('grantwish.wav')
					world.SetMedal("Rise great dragon",usr)
					spawn(9000) world.dragonball_loader()

				if("Kill a single player(Free Wish)")
					world.SetMedal("Rise great dragon",usr)
					var/list/Menu = list()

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

					else
						if(usr.grav <= 0)
							sleep(6)
							usr.icon_state = ""
							if(!usr)return
							if(!M)return
							world << "<font color = red>[M] Has been wished to die by [usr]!</font>"
							sleep(60)
							M.loc = locate(55,8,3)
							M.dead = 1
							M.overlays += usr.halo
							world << "<FONT color = red>Dragon ball Information:<FONT color = White> [M] was owned by [usr]!"
							sleep(10)
							usr.icon_state = ""
							alert("Shenron: Your wish has been granted!")
							view() << sound('grantwish.wav')
							world << "<font color = green>The sky turns to it's normal color as the Shenron grants the wish and departs from Earth!</font>"
							spawn(9000) world.dragonball_loader()

				if("Nothing")
					world.SetMedal("Rise great dragon",usr)
					alert("Shenron: Your wish has been granted!")
					view() << sound('grantwish.wav')
					world << "<font color = green>The sky turns to it's normal color as the Shenron grants the wish and departs from Earth!</font>"
					spawn(9000) world.dragonball_loader()


//********************************************************************************************//
//********************************************************************************************//
//************************************Namekian Dragonballs************************************//
//********************************************************************************************//
//********************************************************************************************//



mob/proc/Summon_Porunga()

	if(src.namek_wishes < 5)
		if(src.n_db_1 && src.n_db_2 && src.n_db_3 && src.n_db_4 && src.n_db_5 && src.n_db_6 && src.n_db_7)
			for(var/obj/Namek_Dragonballs/O in src)
				del O

			src.n_db_1 = 0
			src.n_db_2 = 0
			src.n_db_3 = 0
			src.n_db_4 = 0
			src.n_db_5 = 0
			src.n_db_6 = 0
			src.n_db_7 = 0

			world << "<font color = green>The Sky Darkens on Namek as Porunga is summoned!</font>"
			src << browse('porunga.jpg',"display=0")
			src << browse("<body bgcolor=\"black\"><center><img src=porunga.jpg><p><font color = \"yellow\" size = 4>You Have Summoned Porunga! </center>")
			src << sound('makewish.wav')

			sleep(30)

			switch(input("What is your wish?", "", text) in list ("Good Karma(Free Wish)","Evil Karma(Free Wish)","Strength","Defense","Ki","Zenni","Level","Power","Training Points","Kill a single player(Free Wish)"))


				if("Zenni")
					src.zenni += 250000000
					src.namek_wishes ++
					src << browse("")
					world << "<font color = green>The sky turns to it's normal color as Porunga grants the wish and departs from Namek!</font>"
					view() << sound('grantwish.wav')
					spawn(14000) world.dragonball_loadern()
					alert("Porunga: Your wish has been granted!")

				if("Good Karma(Free Wish)")
					src.karma = "Good"
					src.karma_rating = 50
					src << browse("")
					sleep(10)
					usr.icon_state = ""
					alert("Porunga: Your wish has been granted!")
					view() << sound('grantwish.wav')
					world << "<font color = green>The sky turns to it's normal color as the Parunga grants the wish and departs from Earth!</font>"
					spawn(9000) world.dragonball_loadern()

				if("Evil Karma(Free Wish)")
					src.karma = "Evil"
					src.karma_rating = 50
					src << browse("")
					sleep(10)
					usr.icon_state = ""
					alert("Porunga: Your wish has been granted!")
					view() << sound('grantwish.wav')
					world << "<font color = green>The sky turns to it's normal color as the Parunga grants the wish and departs from Earth!</font>"
					spawn(9000) world.dragonball_loadern()

				if("Level")
					var/amount = rand(100,200)
					while(amount > 0)
						usr.exp = usr.tnl
						usr.Level_Up()
						amount -= 1
						sleep(5)
					src << browse("")
					world << "<font color = green>The sky turns to it's normal color as Porunga grants the wish and departs from Namek!</font>"
					view() << sound('grantwish.wav')
					src.namek_wishes ++
					spawn(14000) world.dragonball_loadern()
					alert("Porunga: Your wish has been granted!")

				if("Training Points")
					var/pboost = (400 * usr.level)
					src << browse("")
					world << "<font color = gray>The sky calms as Porunga departs!</font>"
					view() << sound('grantwish.wav')
					src.namek_wishes ++
					src.tp += pboost
					src << "<font color=white>Porunga: </font>You gained <font color =white>[pboost]</font> Training Points!"
					spawn(14000) world.dragonball_loaderm()
					alert("Porunga: Your wish has been granted!")

				if("Power")
					var/pboost = (800 * usr.level)
					src.namek_wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Porunga departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					view() << sound('grantwish.wav')
					src << "<font color=white>Porunga: </font>You gained <font color =white>[pboost]</font> power!"
					src.powerlevel_max += pboost
					alert("Porunga: Your wish has been granted!")

				if("Ki")
					var/pboost = (800 * usr.level)
					src.namek_wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Porunga departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					view() << sound('grantwish.wav')
					src << "<font color=white>Porunga: </font>You gained <font color =white>[pboost]</font> KI!"
					src.ki_max += pboost
					alert("Porunga: Your wish has been granted!")

				if("Strength")
					var/pboost = (800 * usr.level)
					src.namek_wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Porunga departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					view() << sound('grantwish.wav')
					src << "<font color=white>Porunga: </font>You gained <font color =white>[pboost]</font> Strength!"
					src.strength_max += pboost
					alert("Porunga: Your wish has been granted!")

				if("Defense")
					var/pboost = (800 * usr.level)
					src.namek_wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Porunga departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					view() << sound('grantwish.wav')
					src << "<font color=white>Porunga: </font>You gained <font color =white>[pboost]</font> Defense!"
					src.defence_max += pboost
					alert("Porunga: Your wish has been granted!")


				if("Kill a single player(Free Wish)")
					var/list/Menu = list()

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

					else
						if(usr.grav <= 0)
							sleep(6)
							usr.icon_state = ""
							if(!usr)return
							if(!M)return
							world << "<font color = red>[M] Has been wished to die by [usr]!</font>"
							sleep(60)
							M.loc = locate(55,8,3)
							M.dead = 1
							M.overlays += usr.halo
							world << "<FONT color = red>Namek Dragon ball Information:<FONT color = White> [M] was owned by [usr]!"
							sleep(10)
							usr.icon_state = ""
							alert("Porunga: Your wish has been granted!")
							view() << sound('grantwish.wav')
							world << "<font color = green>The sky turns to it's normal color as the Parunga grants the wish and departs from Earth!</font>"
							spawn(9000) world.dragonball_loadern()


	else
		if(src.n_db_1 && src.n_db_2 && src.n_db_3 && src.n_db_4 && src.n_db_5 && src.n_db_6 && src.n_db_7)
			for(var/obj/Namek_Dragonballs/O in src)
				del O

			src.n_db_1 = 0
			src.n_db_2 = 0
			src.n_db_3 = 0
			src.n_db_4 = 0
			src.n_db_5 = 0
			src.n_db_6 = 0
			src.n_db_7 = 0

			world << "<font color = green>The Sky Darkens on Namek as Porunga is summoned!</font>"
			src << browse('porunga.jpg',"display=0")
			src << browse("<body bgcolor=\"black\"><center><img src=porunga.jpg><p><font color = \"yellow\" size = 4>You Have Summoned Porunga! </center>")
			src << sound('makewish.wav')

			sleep(30)

			switch(input("What is your wish?", "", text) in list ("Kill a single player(Free Wish)","Good Karma(Free Wish)","Evil Karma(Free Wish)"))


				if("Kill a single player(Free Wish)")
					var/list/Menu = list()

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

					else
						if(usr.grav <= 0)
							sleep(6)
							usr.icon_state = ""
							if(!usr)return
							if(!M)return
							world << "<font color = red>[M] Has been wished to die by [usr]!</font>"
							sleep(60)
							M.loc = locate(55,8,3)
							M.dead = 1
							M.overlays += usr.halo
							world << "<FONT color = red>Namek Dragonball Information:<FONT color = White> [M] was owned by [usr]!"
							sleep(10)
							usr.icon_state = ""
							alert("Porunga: Your wish has been granted!")
							view() << sound('grantwish.wav')
							world << "<font color = green>The sky turns to it's normal color as the Parunga grants the wish and departs from Earth!</font>"
							spawn(9000) world.dragonball_loadern()

				if("Good Karma(Free Wish)")
					src.karma = "Good"
					src.karma_rating = 50
					src << browse("")
					sleep(10)
					usr.icon_state = ""
					alert("Porunga: Your wish has been granted!")
					view() << sound('grantwish.wav')
					world << "<font color = green>The sky turns to it's normal color as the Parunga grants the wish and departs from Earth!</font>"
					spawn(9000) world.dragonball_loadern()

				if("Evil Karma(Free Wish)")
					src.karma = "Evil"
					src.karma_rating = 50
					src << browse("")
					sleep(10)
					usr.icon_state = ""
					alert("Porunga: Your wish has been granted!")
					view() << sound('grantwish.wav')
					world << "<font color = green>The sky turns to it's normal color as the Parunga grants the wish and departs from Earth!</font>"
					spawn(9000) world.dragonball_loadern()



//********************************************************************************************//
//********************************************************************************************//
//************************************Black Star Dragonballs**********************************//
//********************************************************************************************//
//********************************************************************************************//



mob/proc/Summon_Omega_Shenron()

	if(src.bs_wishes < 4)
		if(src.bs_db_1 && src.bs_db_2 && src.bs_db_3 && src.bs_db_4 && src.bs_db_5 && src.bs_db_6 && src.bs_db_7)
			for(var/obj/Black_Star_Dragonballs/O in src)
				del O

			src.bs_db_1 = 0
			src.bs_db_2 = 0
			src.bs_db_3 = 0
			src.bs_db_4 = 0
			src.bs_db_5 = 0
			src.bs_db_6 = 0
			src.bs_db_7 = 0

			world << "<font color = gray>The Sky Darkens Over The Whole Universe as Red Shenron is Summoned!</font>"
			src << browse('RedShenron.jpg',"display=0")
			src << browse("<body bgcolor=\"black\"><center><img src=RedShenron.jpg><p><font color = \"red\" size = 4>You Have Summoned Red Shenron! </center>")
			src << sound('makewish.wav')

			sleep(30)

			switch(input("What is your wish?", "", text) in list ("Zenni","Ki","Strength","Defense","Level","Power","Training Points","Good Karma(Free Wish)","Evil Karma(Free Wish)","Kill a single player(Free Wish)"))


				if("Zenni")
					src.zenni += 200000000
					src.bs_wishes ++
					src << browse("")
					world << "<font color = grey>The sky calms as Red Shenron departs!</font>"
					view() << sound('grantwish.wav')
					spawn(14000) world.dragonball_loaderbs()
					alert("Red Shenron: Your wish has been granted!")


				if("Level")
					var/amount = rand(800,1250)
					while(amount > 0)
						usr.exp = usr.tnl
						usr.Level_Up()
						amount -= 1
						sleep(5)
					src << browse("")
					world << "<font color = grey>The sky calms as Red Shenron departs!</font>"
					view() << sound('grantwish.wav')
					src.bs_wishes ++
					spawn(14000) world.dragonball_loaderbs()
					alert("Red Shenron: Your wish has been granted!")


				if("Training Points")
					var/pboost = (500 * usr.level)
					src << browse("")
					world << "<font color = gray>The sky calms as Red Shenron departs!</font>"
					view() << sound('grantwish.wav')
					src.bs_wishes ++
					src.tp += pboost
					src << "<font color=white>Red Shenron: </font>You gained <font color =white>[pboost]</font> Training Points!"
					spawn(14000) world.dragonball_loaderm()
					alert("Red Shenron: Your wish has been granted!")

				if("Power")
					var/pboost = (1000 * usr.level)
					src.bs_wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Red Shenron departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					view() << sound('grantwish.wav')
					src << "<font color=white>Red Shenron: </font>You gained <font color =white>[pboost]</font> power!"
					src.powerlevel_max += pboost
					alert("Red Shenron: Your wish has been granted!")

				if("Ki")
					var/pboost = (1000 * usr.level)
					src.bs_wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Red Shenron departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					view() << sound('grantwish.wav')
					src << "<font color=white>Red Shenron: </font>You gained <font color =white>[pboost]</font> KI!"
					src.ki_max += pboost
					alert("Red Shenron: Your wish has been granted!")

				if("Strength")
					var/pboost = (1000 * usr.level)
					src.bs_wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Red Shenron departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					view() << sound('grantwish.wav')
					src << "<font color=white>Red Shenron: </font>You gained <font color =white>[pboost]</font> Strength!"
					src.strength_max += pboost
					alert("Red Shenron: Your wish has been granted!")

				if("Defense")
					var/pboost = (1000 * usr.level)
					src.bs_wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Red Shenron departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					view() << sound('grantwish.wav')
					src << "<font color=white>Mystic Shenron: </font>You gained <font color =white>[pboost]</font> Defense!"
					src.defence_max += pboost
					alert("Red Shenron: Your wish has been granted!")

				if("Evil Karma(Free Wish)")
					src.karma = "Evil"
					src.karma_rating = 50
					alert("Red Shenron: Your wish has been granted!")
					src << browse("")
					world << "<font color = green>The sky calms as Red Shenron departs!</font>"
					view() << sound('grantwish.wav')
					spawn(9000) world.dragonball_loaderbs()

				if("Good Karma(Free Wish)")
					src.karma = "Good"
					src.karma_rating = 50
					alert("Red Shenron: Your wish has been granted!")
					src << browse("")
					world << "<font color = green>The sky calms as Red Shenron departs!</font>"
					view() << sound('grantwish.wav')
					spawn(9000) world.dragonball_loaderbs()

				if("Kill a single player(Free Wish)")
					var/list/Menu = list()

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

					else
						if(usr.grav <= 0)
							sleep(6)
							usr.icon_state = ""
							if(!usr)return
							if(!M)return
							world << "<font color = red>[M] Has been wished to die by [usr]!</font>"
							sleep(60)
							M.loc = locate(55,8,3)
							M.dead = 1
							M.overlays += usr.halo
							world << "<FONT color = red>Black Star Information:<FONT color = White> [M] was owned by [usr]!"
							sleep(10)
							usr.icon_state = ""
							alert("RedShenron: Your wish has been granted!")
							view() << sound('grantwish.wav')
							world << "<font color = green>The sky turns to it's normal color as the Red Dragon grants the wish and departs from Earth!</font>"
							spawn(9000) world.dragonball_loaderbs()

	else
		if(src.bs_db_1 && src.bs_db_2 && src.bs_db_3 && src.bs_db_4 && src.bs_db_5 && src.bs_db_6 && src.bs_db_7)
			for(var/obj/Black_Star_Dragonballs/O in src)
				del O

			src.bs_db_1 = 0
			src.bs_db_2 = 0
			src.bs_db_3 = 0
			src.bs_db_4 = 0
			src.bs_db_5 = 0
			src.bs_db_6 = 0
			src.bs_db_7 = 0

			world << "<font color = gray>The Sky Darkens Over The Whole Universe as Red Shenron is Summoned!</font>"
			src << browse('RedShenron.jpg',"display=0")
			src << browse("<body bgcolor=\"black\"><center><img src=RedShenron.jpg><p><font color = \"red\" size = 4>You Have Summoned Red Shenron! </center>")
			src << sound('makewish.wav')

			sleep(30)

			switch(input("What is your wish?", "", text) in list ("Good Karma(Free Wish)","Evil Karma(Free Wish)","Kill a single player(Free Wish)"))

				if("Evil Karma(Free Wish)")
					src.karma = "Evil"
					src.karma_rating = 100
					alert("Red Shenron: Your wish has been granted!")
					src << browse("")
					world << "<font color = green>The sky calms as Red Shenron departs!</font>"
					view() << sound('grantwish.wav')
					spawn(9000) world.dragonball_loaderbs()

				if("Good Karma(Free Wish)")
					src.karma = "Good"
					src.karma_rating = 100
					alert("Red Shenron: Your wish has been granted!")
					src << browse("")
					world << "<font color = green>The sky calms as Red Shenron departs!</font>"
					view() << sound('grantwish.wav')
					spawn(9000) world.dragonball_loaderbs()

				if("Kill a single player(Free Wish)")
					var/list/Menu = list()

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

					else
						if(usr.grav <= 0)
							sleep(6)
							usr.icon_state = ""
							if(!usr)return
							if(!M)return
							world << "<font color = red>[M] Has been wished to die by [usr]!</font>"
							sleep(60)
							M.loc = locate(55,8,3)
							M.dead = 1
							M.overlays += usr.halo
							world << "<FONT color = red>Black Star Information:<FONT color = White> [M] was owned by [usr]!"
							sleep(10)
							usr.icon_state = ""
							alert("RedShenron: Your wish has been granted!")
							view() << sound('grantwish.wav')
							world << "<font color = green>The sky turns to it's normal color as the Red Dragon grants the wish and departs from Earth!</font>"
							spawn(9000) world.dragonball_loaderbs()


//********************************************************************************************//
//********************************************************************************************//
//************************************Mystic Dragonballs**************************************//
//********************************************************************************************//
//********************************************************************************************//



mob/proc/Summon_Mystic_Dragon()

	if(src.m_wishes < 3)
		if(src.m_db_1 && src.m_db_2 && src.m_db_3 && src.m_db_4 && src.m_db_5 && src.m_db_6 && src.m_db_7)
			for(var/obj/Mystic_Dragonballs/O in src)
				del O

			src.m_db_1 = 0
			src.m_db_2 = 0
			src.m_db_3 = 0
			src.m_db_4 = 0
			src.m_db_5 = 0
			src.m_db_6 = 0
			src.m_db_7 = 0

			world << "<font color = gray>The Sky Darkens as Mystic Shenron is Summoned!</font>"
			src << browse('MysticShenron.jpg',"display=0")
			src << browse("<body bgcolor=\"black\"><center><img src=MysticShenron.jpg><p><font color = \"red\" size = 4>You Have Summoned Mystic Shenron! </center>")
			src << sound('makewish.wav')

			sleep(30)

			switch(input("What is your wish?", "", text) in list ("Ki","Strength","Defense","Zenni","Level","Power","Training Points","Good Karma(Free Wish)","Evil Karma(Free Wish)","Kill a single player(Free Wish)"))


				if("Zenni")
					src.zenni += 2000000000
					src.m_wishes ++
					src << browse("")
					world << "<font color = grey>The sky calms as Mystic Shenron departs!</font>"
					view() << sound('grantwish.wav')
					spawn(14000) world.dragonball_loaderm()
					alert("Mystic Shenron: Your wish has been granted!")


				if("Level")
					var/amount = rand(1000,1550)
					while(amount > 0)
						usr.exp = usr.tnl
						usr.Level_Up()
						amount -= 1
						sleep(5)
					src << browse("")
					world << "<font color = grey>The sky calms as Mystic Shenron departs!</font>"
					view() << sound('grantwish.wav')
					src.m_wishes ++
					spawn(14000) world.dragonball_loaderm()
					alert("Mystic Shenron: Your wish has been granted!")


				if("Training Points")
					var/pboost = (600 * usr.level)
					src << browse("")
					world << "<font color = gray>The sky calms as Mystic Shenron departs!</font>"
					view() << sound('grantwish.wav')
					src.m_wishes ++
					src.tp += pboost
					src << "<font color=white>Mystic Shenron: </font>You gained <font color =white>[pboost]</font> Training Points!"
					spawn(14000) world.dragonball_loaderm()
					alert("Mystic Shenron: Your wish has been granted!")

				if("Power")
					var/pboost = (1200 * usr.level)
					src.m_wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Mystic Shenron departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					view() << sound('grantwish.wav')
					src << "<font color=white>Mystic Shenron: </font>You gained <font color =white>[pboost]</font> power!"
					src.powerlevel_max += pboost
					alert("Mystic Shenron: Your wish has been granted!")

				if("Ki")
					var/pboost = (1200 * usr.level)
					src.m_wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Mystic Shenron departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					view() << sound('grantwish.wav')
					src << "<font color=white>Mystic Shenron: </font>You gained <font color =white>[pboost]</font> KI!"
					src.ki_max += pboost
					alert("Mystic Shenron: Your wish has been granted!")

				if("Strength")
					var/pboost = (1200 * usr.level)
					src.m_wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Mystic Shenron departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					view() << sound('grantwish.wav')
					src << "<font color=white>Mystic Shenron: </font>You gained <font color =white>[pboost]</font> Strength!"
					src.strength_max += pboost
					alert("Mystic Shenron: Your wish has been granted!")

				if("Defense")
					var/pboost = (1200 * usr.level)
					src.m_wishes ++
					src << browse("")
					world << "<font color = gray>The sky calms as Mystic Shenron departs!</font>"
					spawn(14000) world.dragonball_loaderm()
					view() << sound('grantwish.wav')
					src << "<font color=white>Mystic Shenron: </font>You gained <font color =white>[pboost]</font> Defense!"
					src.defence_max += pboost
					alert("Mystic Shenron: Your wish has been granted!")

				if("Evil Karma(Free Wish)")
					src.karma = "Evil"
					src.karma_rating = 50
					alert("Mystic Shenron: Your wish has been granted!")
					src << browse("")
					world << "<font color = green>The sky calms as Mystic Shenron departs!</font>"
					view() << sound('grantwish.wav')
					spawn(9000) world.dragonball_loaderm()

				if("Good Karma(Free Wish)")
					src.karma = "Good"
					src.karma_rating = 50
					alert("Mystic Shenron: Your wish has been granted!")
					src << browse("")
					world << "<font color = green>The sky calms as Mystic Shenron departs!</font>"
					view() << sound('grantwish.wav')
					spawn(9000) world.dragonball_loaderm()

				if("Kill a single player(Free Wish)")
					var/list/Menu = list()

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

					else
						if(usr.grav <= 0)
							sleep(6)
							usr.icon_state = ""
							if(!usr)return
							if(!M)return
							world << "<font color = red>[M] Has been wished to die by [usr]!</font>"
							sleep(60)
							M.loc = locate(55,8,3)
							M.dead = 1
							M.overlays += usr.halo
							world << "<FONT color = red>Mystic Dragon Ball Information:<FONT color = White> [M] was owned by [usr]!"
							sleep(10)
							usr.icon_state = ""
							alert("RedShenron: Your wish has been granted!")
							view() << sound('grantwish.wav')
							world << "<font color = green>The sky turns to it's normal color as the Mystic Dragon grants the wish and departs from Earth!</font>"
							spawn(9000) world.dragonball_loaderm()

	else
		if(src.m_db_1 && src.m_db_2 && src.m_db_3 && src.m_db_4 && src.m_db_5 && src.m_db_6 && src.m_db_7)
			for(var/obj/Mystic_Dragonballs/O in src)
				del O

			src.m_db_1 = 0
			src.m_db_2 = 0
			src.m_db_3 = 0
			src.m_db_4 = 0
			src.m_db_5 = 0
			src.m_db_6 = 0
			src.m_db_7 = 0

			world << "<font color = gray>The Sky Darkens as Mystic Shenron is Summoned!</font>"
			src << browse('MysticShenron.jpg',"display=0")
			src << browse("<body bgcolor=\"black\"><center><img src=MysticShenron.jpg><p><font color = \"red\" size = 4>You Have Summoned Mystic Shenron! </center>")
			src << sound('makewish.wav')

			sleep(30)

			switch(input("What is your wish?", "", text) in list ("Good Karma(Free Wish)","Evil Karma(Free Wish)","Kill a single player(Free Wish)"))

				if("Evil Karma(Free Wish)")
					src.karma = "Evil"
					src.karma_rating = 50
					alert("Mystic Shenron: Your wish has been granted!")
					src << browse("")
					world << "<font color = green>The sky calms as Mystic Shenron departs!</font>"
					view() << sound('grantwish.wav')
					spawn(9000) world.dragonball_loaderm()

				if("Good Karma(Free Wish)")
					src.karma = "Good"
					src.karma_rating = 50
					alert("Mystic Shenron: Your wish has been granted!")
					src << browse("")
					world << "<font color = green>The sky calms as Mystic Shenron departs!</font>"
					view() << sound('grantwish.wav')
					spawn(9000) world.dragonball_loaderm()

				if("Kill a single player(Free Wish)")
					var/list/Menu = list()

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

					else
						if(usr.grav <= 0)
							sleep(6)
							usr.icon_state = ""
							if(!usr)return
							if(!M)return
							world << "<font color = red>[M] Has been wished to die by [usr]!</font>"
							sleep(60)
							M.loc = locate(55,8,3)
							M.dead = 1
							M.overlays += usr.halo
							world << "<FONT color = red>Mystic Dragon Ball Information:<FONT color = White> [M] was owned by [usr]!"
							sleep(10)
							usr.icon_state = ""
							alert("RedShenron: Your wish has been granted!")
							view() << sound('grantwish.wav')
							world << "<font color = green>The sky turns to it's normal color as the Mystic Dragon grants the wish and departs from Earth!</font>"
							spawn(9000) world.dragonball_loaderm()