obj/Justice/icon = 'Justice.dmi'
obj/Kamehamehab/icon = 'powerkib.dmi'
obj/crusher/icon = 'CrusherBallCharge.dmi'
obj/JusticePrism/icon = 'Prism.dmi'
obj/JusticeShot/icon = 'DodonRay.dmi'
mob/var/Justice_lock = 0
mob/learn/Majin
	verb
		Justice(mob/M in oview(6))
			set category = "Admin Techs"

			if(src.doing)
				src << "You are already doing something!"
				return

			if(usr.doing)
				usr << "You are already doing something!"
				return

			if(src.buku)
				return

			if(src.dead)
				return

			var/ki_damage = round(usr.ki_max * 9999.00)
			var/ki_cost = round(src.ki_max * 0.05)

			if(src.ki >= ki_cost)
				if(!src.doing)
					src.frozen = 1
					src.doing = 1
					usr.doing = 1
					usr.speeding = 1
					src.speeding = 1
					usr.frozen = 1
					src.ki -= ki_cost
					world << "<FONT COLOR = #87ceeb>[src]: You will PAY for your petty crimes faggot!</font>"
					src.icon_state = "enrage"
					t_x = usr.x
					t_y = usr.y
					t_z = usr.z
					src.icon_state = "IT"
					usr.x = src:x
					usr.y = src:y+4
					usr.z = src:z
					src.icon_state = ""
					src.icon_state = "enrage"
					src.underlays += aura
					spawn(100) src.underlays -= aura
					view(6) << sound('turbo.wav')
					src.frozen = 1
					usr.frozen = 1
					usr.speeding = 1
					src.speeding = 1
					sleep(20)
					Explode(new /Effect/BasicBoom(src.loc,1,6))
					sleep(50)
					src.frozen = 1
					usr.frozen = 1
					usr.speeding = 1
					src.speeding = 1
					for(var/turf/T in view(src,8))
						var/chance = roll(1,20)
						if(chance == 15)
							missile(new/obj/crusher, T, src)
					sleep(20)
					world << "<FONT COLOR = #87ceeb>[src]: Prepear yo bitch ass!</font>"
					for(var/turf/T in view(src,4))
						var/chance = roll(1,20)
						if(chance == 15)
							missile(new/obj/crusher, T, src)
					sleep(2)
					for(var/turf/T in view(src,6))
						var/chance = roll(1,20)
						if(chance == 15)
							missile(new/obj/crusher, T, src)
					sleep(2)
					for(var/turf/T in view(src,8))
						var/chance = roll(1,20)
						if(chance == 15)
							missile(new/obj/crusher, T, src)
					sleep(2)
					for(var/turf/T in view(src,10))
						var/chance = roll(1,20)
						if(chance == 15)
							missile(new/obj/crusher, T, src)
					sleep(20)
					spawn(5) src.doing = 0
					spawn(5) src.frozen = 0
					world << "<FONT COLOR = red>[src]: First... Blast Barrage!</font>"
					for(var/turf/T in oview(M,10))
						var/chance = roll(1,10)
						if(chance == 8)
							missile(new/obj/Justice, T, M)
					sleep(5)
					for(var/turf/T in oview(M,10))
						var/chance = roll(1,10)
						if(chance == 8)
							missile(new/obj/Justice, T, M)
					sleep(5)
					for(var/turf/T in oview(M,10))
						var/chance = roll(1,10)
						if(chance == 8)
							missile(new/obj/Justice, T, M)
					sleep(30)
					world << "<FONT COLOR = yellow>[src]: Second... Smash Prism!</font>"
					for(var/turf/T in view(src,8))
						var/chance = roll(1,20)
						if(chance == 15)
							missile(new/obj/crusher, T, src)
					for(var/turf/T in oview(M,10))
						var/chance = roll(1,10)
						if(chance == 8)
							missile(new/obj/JusticePrism, T, M)
					sleep(5)
					for(var/turf/T in oview(M,10))
						var/chance = roll(1,10)
						if(chance == 8)
							missile(new/obj/JusticePrism, T, M)
					sleep(5)
					for(var/turf/T in oview(M,10))
						var/chance = roll(1,10)
						if(chance == 8)
							missile(new/obj/JusticePrism, T, M)
					sleep(30)
					world << "<FONT COLOR = yellow>[src]: And Thirdly... Super Powershot!</font>"
					for(var/turf/T in view(src,8))
						var/chance = roll(1,20)
						if(chance == 15)
							missile(new/obj/crusher, T, src)
					for(var/turf/T in oview(M,10))
						var/chance = roll(1,10)
						if(chance == 8)
							missile(new/obj/JusticeShot, T, M)
					sleep(5)
					for(var/turf/T in oview(M,10))
						var/chance = roll(1,10)
						if(chance == 8)
							missile(new/obj/JusticeShot, T, M)
					sleep(5)
					for(var/turf/T in oview(M,10))
						var/chance = roll(1,10)
						if(chance == 8)
							missile(new/obj/JusticeShot, T, M)
					sleep(30)
					world << "<FONT COLOR = green>[src]: And now for Ultimate Barrage!</font>"

					missile(new/obj/Kamehameha, usr, M)
					src.icon_state = "IT"
					usr.x = src:x+4
					usr.y = src:y
					usr.z = src:z
					sleep(20)
					missile(new/obj/Kamehameha, usr, M)
					usr.x = src:x
					usr.y = src:y-4
					usr.z = src:z
					sleep(10)
					missile(new/obj/Kamehameha, usr, M)
					usr.x = src:x
					usr.y = src:y-4
					usr.z = src:z
					sleep(5)
					missile(new/obj/Kamehameha, usr, M)
					usr.x = src:x-4
					usr.y = src:y
					usr.z = src:z
					world << "<FONT COLOR = green>[src]: THIS IS THE END MOTHERFUCKUH!!!</font>"
					usr.x = src:x-4
					usr.y = src:y
					usr.z = src:z
					missile(new/obj/Kamehameha, usr, M)
					usr.x = src:x
					usr.y = src:y+4
					usr.z = src:z
					sleep(10)
					missile(new/obj/Kamehameha, usr, M)
					usr.x = src:x
					usr.y = src:y+4
					usr.z = src:z
					sleep(10)
					missile(new/obj/Kamehameha, usr, M)
					usr.x = src:x+4
					usr.y = src:y
					usr.z = src:z
					sleep(10)
					missile(new/obj/Kamehameha, usr, M)
					sleep(20)
					missile(new/obj/Kamehameha, usr, M)
					sleep(15)
					missile(new/obj/Kamehameha, usr, M)
					sleep(10)
					missile(new/obj/Kamehameha, usr, M)
					sleep(5)
					world << "<FONT COLOR = green>[src]: Hahaha, Now you will think twice before crossing my path You Stupid Bitch!</font>"
					src.icon_state = "big bang"
					usr.x = t_x
					usr.y = t_y
					usr.z = t_z
					src.frozen = 0
					usr.frozen = 0
					usr.speeding = 0
					src.speeding = 0
					src.doing = 0
					usr.doing = 0
					if(M.z == usr.z)
						usr << "\red [M] has avoided some of the blasts."
						M << "<font color=lime>You avoided some of the damage!"
						ki_damage = round(usr.ki_max * 9999.00)
						M.powerlevel -= ki_damage
					else
						M.powerlevel -= ki_damage
					M.SmallKiDeathCheck(src)
					src.hzg_lock = 1
					spawn(150) src.hzg_lock = 0


			src.afk_time = 0

