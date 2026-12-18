mob/var/flare_lock = 0
mob/learn/Majin
	verb
		Solar_Flare(mob/M in oview(6))
			set category = "Techniques"

			if(usr.doing)
				src << "You are already doing something!"
				return

			if(src.monkey)
				usr << "You cannot use this skill at the moment."
				return

			if(usr.buku)
				return

			if(src.safe)
				src << "You are currently safe and cannot attack."
				return

			for(var/turf/Floors/Safe_Zone/S in view(1))
				if(S in view(8))
					usr << "They are in a Safe Zone!"
					return

			if(usr.dead)
				return

			if(usr.ki_lock)
				src << "Cannot use this Technique at his time"
				return

			if(M.safe == 1)
				usr << "<font size = -1><font size = -1><B>A force stops you from attacking [M.name]!"
				return

			var/ki_cost = round(src.ki_max * 0.50)

			if(src.ki >= ki_cost)
				if(!src.doing)
					src.ki_lock = 1
					spawn(10) src.ki_lock = 0
					spawn(30) src.doing = 0
					src.doing = 1
					src.ki -= ki_cost
					view(6) << "<font color = green>[src]:</font> Solar Flare!"
					view(6) << sound('solarflare.wav')
					M.sight |= BLIND
					sleep(30)
					M.sight &= ~BLIND


			src.afk_time = 0
