obj/smile/icon = 'Smile.dmi'
mob/var/smile_lock = 0
mob/learn/Majin
	verb
		Smilez(mob/M in oview(6))
			set category = "Admin Techs"

			if(src.doing)
				src << "You are already doing something!"
				return

			if(src.buku)
				return

			if(src.dead)
				return

			var/ki_damage = round(usr.ki_max * 0.05)
			var/ki_cost = round(src.ki_max * 0.05)

			if(src.ki >= ki_cost)
				if(!src.doing)
					src.ki_lock = 1
					spawn(10) src.ki_lock = 0
					src.doing = 1
					src.ki -= ki_cost
					world << "<FONT SIZE = 3><FONT COLOR = #87ceeb>[src]: Guess what?</font>"
					sleep(20)
					world << "<FONT SIZE = 4><FONT COLOR = #87ceeb>[src]: Smile!!!</font>"
					spawn(5) src.doing = 0
					spawn(5) src.frozen = 0


					for(var/turf/T in view(src,8))
						var/chance = roll(1,8)
						if(chance == 6)
							missile(new/obj/smile, T, M)
					if(M.z == usr.z)
						usr << "\red [M] has avoided some of the blasts."
						M << "<font color=lime>You avoided some of the damage!"
						ki_damage = round(usr.ki_max * 0.05)
						M.powerlevel -= ki_damage
					else
						M.powerlevel -= ki_damage
					M.SmallKiDeathCheck(src)
					src.hzg_lock = 1
					spawn(150) src.hzg_lock = 0


			src.afk_time = 0

