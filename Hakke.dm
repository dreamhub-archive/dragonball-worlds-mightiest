mob/learn/verb
	Hakke()
		set category = "Admin Techs"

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
				M.frozen = 1
				M.attack_lock = 1
				M.speeding = 1
				M.zanzoken = 0
				M.ki_lock = 1
				M.it_lock = 1
				M.buku = 0
				M.donut_wrapped = 1
				usr.x = M.x
				usr.y = M.y+4
				usr.z = M.z
				world << "<font size = -1><B> You shall suffer mortal!"
				view(6) << sound('turbo.wav')
				for(var/turf/T in view(src,4))
					var/chance = roll(1,20)
					if(chance == 15)
						missile(new/obj/crusher, T, src)
				src.icon_state = "enrage"
				for(var/turf/T in view(src,8))
					var/chance = roll(1,20)
					if(chance == 15)
						missile(new/obj/crusher, T, src)
				sleep(5)
				for(var/turf/T in view(src,8))
					var/chance = roll(1,20)
					if(chance == 15)
						missile(new/obj/crusher, T, src)
				usr.frozen = 1
				usr.doing = 1
				usr.underlays += usr.small_hakke
				sleep(15)
				if(!M)return
				usr.underlays -= usr.small_hakke
				usr.underlays += usr.big_hakke
				sleep(20)
				usr.underlays -= usr.big_hakke
				src.icon_state = ""
				world << "<font size = 2><font color = yellow> Power up complete!"
				sleep(6)
				world << "<font color = red> HAAAA!"
				missile(new/obj/Kamehameha, usr, M)
				sleep(6)
				world << "<font color = red> HAAAA!"
				missile(new/obj/Kamehameha, usr, M)
				sleep(6)
				world << "<font color = red> HAAAA!"
				missile(new/obj/Kamehameha, usr, M)
				sleep(6)
				world << "<font color = red> HAAAA!"
				missile(new/obj/Kamehameha, usr, M)
				sleep(6)
				world << "<font color = red> HAAAA!"
				missile(new/obj/Kamehameha, usr, M)
				world << "<font size = 2><font color = yellow> Seems you're stronger than I thought!"
				sleep(10)
				world << "<font size = 2><font color = yellow> So be it, get ready for round 2!"
				Explode(new /Effect/BasicBoom(src.loc,1,8))
				usr.icon_state = "Enrage"
				src.underlays -= aura
				src.underlays += aura
				spawn(25) src.underlays -= aura
				usr.underlays += usr.small_hakke
				sleep(15)
				if(!M)return
				usr.underlays -= usr.small_hakke
				usr.underlays += usr.big_hakke
				sleep(50)
				usr.underlays -= usr.big_hakke
				for(var/loop, loop <= 2, loop++)
					missile(new/obj/Kamehameha, usr, M)
					sleep(1)
				usr.x = src:x+4
				usr.y = src:y
				usr.z = src:z
				for(var/loop, loop <= 2, loop++)
					missile(new/obj/Kamehameha, usr, M)
					sleep(1)
				usr.x = src:x
				usr.y = src:y-8
				usr.z = src:z
				for(var/loop, loop <= 2, loop++)
					missile(new/obj/Kamehameha, usr, M)
					sleep(1)
				usr.x = src:x-8
				usr.y = src:y
				usr.z = src:z
				for(var/loop, loop <= 2, loop++)
					missile(new/obj/Kamehameha, usr, M)
					sleep(1)
				world << "<font size = 2><FONT color = red>This is the END Mortal!"
				usr.x = src:x
				usr.y = src:y+8
				usr.z = src:z
				sleep(5)
				usr.x = src:x+4
				usr.y = src:y
				usr.z = src:z
				usr.underlays += usr.small_hakke
				sleep(20)
				usr.underlays -= usr.small_hakke
				sleep(20)
				usr.underlays += usr.big_hakke
				src.overlays += small_Power_ballz
				for(var/turf/T in view(src,8))
					var/chance = roll(1,20)
					if(chance == 15)
						missile(new/obj/crusher, T, src)
				sleep(50)
				for(var/turf/T in view(src,8))
					var/chance = roll(1,20)
					if(chance == 15)
						missile(new/obj/crusher, T, src)
				src.overlays -= small_Power_ballz
				src.overlays += big_Power_ballz
				for(var/turf/T in view(src,8))
					var/chance = roll(1,20)
					if(chance == 15)
						missile(new/obj/crusher, T, src)
				sleep(50)
				src.overlays -= big_Power_ballz
				missile(new/obj/techs/Overlays/Power_Ball_Centerz, usr, M)
				M.frozen = 0
				M.attack_lock = 0
				M.speeding = 0
				M.zanzoken = 0
				M.ki_lock = 0
				M.it_lock = 0
				M.buku = 0
				M.donut_wrapped = 0
				M.doing = 0
				usr.doing = 0
				usr.frozen = 0
				usr.buku = 0
				sleep(10)
				M.loc = locate(55,8,3)
				M.dead = 1
				M.overlays += usr.halo
				usr.underlays -= usr.big_hakke
				world << "<FONT color = red>Battle Information:<FONT color = White> [M] was owned by [usr]!"
				sleep(20)
				world << "<font size = 2><FONT color = red>Nothing a bit of TLC couldn't fix!"
			else
				return

		usr.afk_time = 0



