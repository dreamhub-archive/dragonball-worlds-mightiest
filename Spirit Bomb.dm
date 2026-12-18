obj/charger2/icon = 'Spirit Bomb Energy.dmi'
mob/var/charging = 0

mob/learn
	verb/Spirit_Bomb(mob/M in oview(6))
		set category = "Techniques"

		var/sb_damage = round((usr.ki_skill / usr.ki_skill_max) + usr.powerlevel_max * 0.40)

		for(var/turf/Floors/Safe_Zone/S in view(7))
			if(S in view(8))
				usr << "They are in a Safe Zone!"
				return

		for(var/turf/Planet_Gravitys/Supreme_Kai/A in view(7))
			if(A in view(8))
				usr << "They are in a Safe Zone!"
				return

		for(var/turf/Planet_Gravitys/King_Kai/D in view(7))
			if(D in view(8))
				usr << "They are in a Safe Zone!"
				return

		if(usr.monkey)
			usr << "You cannot use this technique at the moment"
			return

		if(!M.pk)
			usr << "[M] Must be a combatant to engage in combat with players!"
			return

		if(M.safe)
			src << "A force stops you from attacking [M]"
			return

		if(M.dead)
			src << "A force stops you from attacking [M]"
			return

		if(!usr.pk)
			usr << "You must be a combatant to engage in combat with players!"
			return

		if(usr.doing)
			src << "You are already doing something!"
			return

		if(src.safe)
			src << "You are currently safe and cannot attack."
			return

		if(sb_damage < 0)
			sb_damage = 100

		if(src.charging)
			return

		if(src.wrapped)
			src << "Your ki has been contained in the goo!"
			return

		if(src.karma == "Evil")
			src << "You must be pure of heart to use the Spirit Bomb technique"
			return

		if(src.rage > 0)
			src << "You must be Calm to use the Spirit Bomb technique"
			return

		if(sb_damage <= src.powerlevel)
			src << "<font size = -1><B>You begin to concentrait your enegry into a Spirit Bomb!"
			src.frozen = 1
			src.doing = 1
			src.icon_state = "spirit bomb"
			src.overlays += small_spirit_bomb
			src.charging = 1
			world << sound('human_spiritbombcharge.wav')

			sleep(15)

			for(var/mob/PC/M2 in world)
				if(M2 == src)continue
				if(M2 == M)continue
				if(M2.type != /mob/PC)continue
				switch(alert(src,"Allow people to donate power to your spirit bomb?","","Yes","No"))
					if("Yes")

						switch(alert(M2,"Donate power to [src.name]'s Spirit Bomb?","","Yes","No"))
							if("Yes")
								var/donate = input(M2,"How much do you wish to Donate?")as num
								if(donate > M2.powerlevel_max)
									M2 << "You don't have enough Power!"
									continue
								if(donate < 1)
									M2 << "You can't donate that much!"
									continue
								else
									sb_damage += donate
									missile(new/obj/charger2, M2, src)
									M2.powerlevel -= donate
							else
								continue
					else
						continue

			while(src.charging)
				switch(alert(src,"Continue Charging the Spirit Bomb?","","Yes","No"))
					if("Yes")
						for(var/mob/PC/M2 in world)
							if(M2 == src)continue
							if(M2 == M)continue
							if(M2.type != /mob/PC)continue
							switch(alert(src,"Allow people to donate power to your Spirit Bomb?","","Yes","No"))
								if("Yes")
									switch(alert(M2,"Donate power to [src.name]'s Spirit Bomb?","","Yes","No"))
										if("Yes")
											var/donate = input(M2,"How much do you wish to Donate?")as num
											if(donate > M2.powerlevel_max)
												M2 << "You don't have enough Power!"
												continue
											if(donate < 1)
												M2 << "You can't donate that much!"
												continue
											else
												sb_damage += donate
												missile(new/obj/charger2, M2, src)
												M2.powerlevel -= donate
												continue
										else
											continue
								else
									continue

						for(var/turf/T in view(src,8))
							var/chance = roll(1,8)
							if(chance == 6)
								missile(new/obj/charger2, T, src)
								sb_damage += src.ki_max * 0.05
					else
						if(!M)return
						src.overlays -= small_spirit_bomb
						src.overlays += big_spirit_bomb
						src.charging = 0

						sleep(10)

						if(!M)return
						world << "<font size = -1><B>[src.name] Spirit Bomb is complete!"

						sleep(15)
						src.overlays -= big_spirit_bomb

						missile(new/obj/techs/Overlays/Spirit_Bomb_Center, usr, M)

						src.icon_state = "spirit bomb"
						src.frozen = 0
						src.doing = 0


						if(M.karma == "Evil")
							M.powerlevel -= sb_damage
							M.BigKiDeathCheck(src)
						else
							world << sound('human_Spiritbombfire.wav')
							world << "\red [M] has survived a powerful Spirit Bomb attack from [src]"

				sleep(25)


