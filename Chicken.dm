mob
	NPC

		Chicken

			name = "{NPC} Chicken"
			icon = 'chicken.dmi'
			icon_state = ""
			density = 0
			dead = 0
			safe = 1

			powerlevel = 2.14748e+030
			powerlevel_max = 2.14748e+030

			ki = 0
			ki_max = 0

			speed = 0.3

			strength = 5000

			karma = "Evil"
			race = "Black Saibaman"

			level = 2000

			KO = 0

			zenni = 500

			frozen = 0

			cooldown = 0

			exp = 100
			tnl = 100

			var/mob/PC/P  //set a new var, the path is /mob/PC, and we will name it for easier typing P.
			New()  //This is called when the atom enters the world
				. = ..()
				src.CreateName()
				spawn() //Spawn here to prevent crashing.  If you want it to wait a set amount of time before calling Wander(), then put a number in the middle of the spawn arguments.
					Wander()

			proc/Wander()
				while(src)
					var/Found = FALSE
					for(P in oview(6)).
						step_away(src,P)
						Found = TRUE
						break
					if(Found != TRUE)
						sleep(9)
					sleep(9)

			Bump(mob/M)  //Override this to tell what it does
				if(istype(M,/mob/PC))
					Attack2(M)          //Attack it with a proc that is defined below.

			proc/Attack2(mob/M)      //new proc called attack
				view(4) << "<font color = red>PKARK!!!!!!!!!"

			verb/Catch()
				set src in oview(8)
				set category = "Actions"

				if(src in get_step(usr,usr.dir))
					if(usr.chicken_caught == 1)
						usr << "You have already caught the chicken!!"
						return

					if(usr.speed > src.speed)
						usr << "You catch the chicken!"
						usr.chicken_caught = 1
						usr.powerlevel_max += 100000
						usr.ki_max += 100000
						usr << "You gain 100,000 Powerlevel!"
						usr << "You gain 100,000 Ki!"
					else
						if(prob(25))
							usr << "You catch the Chicken!"
							usr.chicken_caught = 1
							usr.powerlevel_max += 1500000
							usr.ki_max += 1500000
							usr << "You gain 1,500,000 Powerlevel!"
							usr << "You gain 1,500,000 Ki!"
						else
							usr << "You miss the Chicken!"
				else
					return


mob/learn/verb
	Transform_Into_Chicken()
		set category = "Admin Techs"

		var/list/Menu = list()
		var/ki_cost = (usr.ki_max / 25)

		for(var/mob/M in world)
			if(istype(M,/mob/PC) || istype(M,/mob/NPC) || istype(M,/mob/Monster))
				if(M.it_lock == 0)
					if(M != "PC")
						Menu.Add(M)

		var/mob/PC/M = input("Morph Who?","Select!") as mob in Menu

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
				M.icon = 'chicken.dmi'
				world << "<FONT color = green>[src] </font><FONT color = yellow>has turned [M] into a chicken!"
				M.loc = locate(55,8,3)
				M.dead = 1
				M.overlays += usr.halo
				sleep(6)
				usr.icon_state = ""
			else
				return

		usr.afk_time = 0
