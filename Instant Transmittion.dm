mob/var/it_blocked = 0

mob/learn/verb
	Instant_Transmission()
		set category = "Techniques"

		var/list/Menu = list()
		var/ki_cost = (usr.ki_max / 25)

		for(var/mob/M in world)
			if(istype(M,/mob/PC) || istype(M,/mob/NPC) || istype(M,/mob/Monster) || istype(M,/mob/Saga))
				if(M.it_lock == 0)
					if(M != "PC")
						Menu.Add(M)

		var/mob/PC/M = input("IT to whom?","Instant Transmission") as mob in Menu

		if(!M)
			return

		if(M.name == "PC")
			return

		if(M.powerlevel == null)
			return

		if(usr.dead == 1)
			usr << "You are dead!"
			return

		if(usr.grav >= 1)
			return

		if(usr.it_lock == 1)
			usr << "You cannot IT at the moment"
			return

		if(usr.doing == 1)
			usr << "You are busy doing something!"
			return

		if(M == usr)
			usr << "You Cannot IT to yourself!"
			return

		if(usr.ki < ki_cost)
			usr << "You do not have enough Ki!"
			return
		else
			if(usr.grav <= 0)
				usr.ki -= ki_cost
				usr << "<B>Locking onto [M]..."
				sleep(10)
				usr << "<B>3..."
				sleep(10)
				usr << "<B>2..."
				sleep(10)
				usr << "<B>1..."
				usr.icon_state = "IT"
				sleep(10)
				usr.icon_state = ""
				if(!usr)return
				if(!M)return
				usr.x = M:x
				usr.y = M:y-1
				usr.z = M:z
				view(6) << "<B>[usr] appears from nowhere!"
				usr.icon_state = "IT"
				sleep(6)
				usr.icon_state = ""
			else
				return

		usr.afk_time = 0



mob/proc/Guild_IT()
	var/list/Menu = list()
	for(var/mob/M in world)
		if(!M.client) continue
		if(M.name != usr.name)
			if(M.in_guild)
				if(M.guild_name == usr.guild_name)
					Menu.Add(M)
	var/mob/M = input("IT to whom?","Guild Instant Transmission") as null | anything in Menu
	if(!M)return

	if(src.it_lock == 0)
		if(M.it_lock == 0)
			if(src.dead == 0)
				if(M.dead == 0)
					if(!M.it_blocked)
						src << "<B>Locking onto [M]..."
						sleep(15)
						src << "<B>[M] Found!"
						src.icon_state = "IT"
						sleep(6)
						src.icon_state = ""
						src.x = M:x
						src.y = M:y-1
						src.z = M:z
						view(6) << "<font size=1><B>[usr.name] appears from nowhere!"
						src.icon_state = "IT"
						sleep(6)
						src.icon_state = ""
					else
						src << "You cannot seem to get a clear lock on [M]'s energy signal..."
						return

