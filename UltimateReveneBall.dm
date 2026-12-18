obj/charger2/icon = 'Ultimate Revenge Ball.dmi'
mob/var/charge = 0

mob/learn
	verb/Ultimate_Revenge_Ball(mob/M in oview(6))
		set category = "Techniques"

		var/sb_damage = round((usr.ki_skill / usr.ki_skill_max) + usr.powerlevel_max * 0.55)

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

		if(src.karma == "Good")
			src << "You must be pure Evil to use the Ultimate Revenge Ball technique"
			return

		if(src.rage > 0)
			src << "You must be Calm to use the Ultimate Revenge Ball technique"
			return

		if(sb_damage <= src.powerlevel)
			src << "<font size = -1><B>You begin to concentrait your enegry into your Ultimate Revenge Ball!"
			src.frozen = 1
			src.doing = 1
			src.icon_state = "spirit bomb"
			src.overlays += small_Ultimate_Revenge_Ball
			src.charging = 1

			sleep(15)

			for(var/mob/PC/M2 in view(6))
				if(M2 == src)continue
				if(M2 == M)continue
				if(M2.type != /mob/PC)continue
				switch(alert(src,"Allow people to donate power to your Ultimate Revenge Ball?","","Yes","No"))
					if("Yes")

						switch(alert(M2,"Donate power to [src.name]'s Ultimate Revenge Ball?","","Yes","No"))
							if("Yes")
								var/donate = input(M2,"How much do you wish to Donate?")as num
								if(donate > M2.powerlevel)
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
				switch(alert(src,"Continue Charging the Ultimate Revenge Ball?","","Yes","No"))
					if("Yes")
						for(var/mob/PC/M2 in view(6))
							if(M2 == src)continue
							if(M2 == M)continue
							if(M2.type != /mob/PC)continue
							switch(alert(src,"Allow people to donate power to your Ultimate Revenge Ball?","","Yes","No"))
								if("Yes")
									switch(alert(M2,"Donate power to [src.name]'s Ultimate Revenge Ball?","","Yes","No"))
										if("Yes")
											var/donate = input(M2,"How much do you wish to Donate?")as num
											if(donate > M2.powerlevel)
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
						src.overlays -= small_Ultimate_Revenge_Ball
						src.overlays += big_Ultimate_Revenge_Ball
						src.charging = 0

						sleep(10)

						if(!M)return
						src << "<font size = -1><B>Your Ultimate Revenge Ball is complete!"

						sleep(15)
						src.overlays -= big_Ultimate_Revenge_Ball

						missile(new/obj/techs/Overlays/Ultimate_Revenge_Ball_Center, usr, M)

						src.icon_state = ""
						src.frozen = 0
						src.doing = 0


						if(M.karma == "Evil")
							M.powerlevel -= sb_damage
							M.BigKiDeathCheck(src)
						else
							view(6) << "\red [src]'s Ultimate Revenge Ball didn't seem to have effected [M]"

				sleep(25)


