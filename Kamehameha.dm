mob/var/learn_kamehameha = 0
mob/var/learn_cont_kame = 0
mob/var/kamehameha_charge = 'Kamehameha Charge.dmi'

obj/techs/beam
	Kamehameha
		name = "Kamehameha"
		icon = 'x100 Kame.dmi'
		b_colour = "blue"

mob/learn/verb
	Kamehameha()
		set category = "Techniques"

		if(usr.doing)
			src << "You are already doing something!"
			return
		if(usr.monkey)
			usr << "You cannot use this skill at the moment."
			return
		if(usr.wrapped)
			usr << "Your ki has been contained in the goo!"
			return
		if(usr.buku)
			usr << "You cannot use this technique while flying."
			return
		if(usr.safe)
			usr << "You are currently safe and cannot attack."
			return
		if(usr.dead)
			usr << "You are dead."
			return
		if(usr.ki_lock)
			usr << "You cannot use this technique at this time."
			return
		if(!usr.pk)
			usr << "You are not a Combatant!"
			return

		for(var/turf/Floors/Safe_Zone/S in view(6))
			if(S in view(8))
				usr << "They are in a Safe Zone!"
				return
		for(var/turf/Planet_Gravitys/Supreme_Kai/A in view(6))
			if(A in view(8))
				usr << "They are in a Safe Zone!"
				return
		for(var/turf/Planet_Gravitys/King_Kai/D in view(6))
			if(D in view(8))
				usr << "They are in a Safe Zone!"
				return

		usr.afk_time = 0
		usr.doing = 1

		var/ki_cost

		if(usr.ki > usr.ki_max)
			ki_cost = round(src.ki_max * 0.35)
		else
			ki_cost = round(src.ki_max * 0.05)


		if(usr.ki >= ki_cost)
			usr.ki -= ki_cost
			usr.underlays += aura_ultimate
			usr.overlays += new /obj/Overlays/AuraTop
			view(6) << sound('aura.wav')
			usr.underlays -= ssj_aura
			usr.underlays -= aura
			usr.overlays += BBK_charge
			view(8) << sound('kamehame.wav')
			view(8) << "<font color = white>[usr.name]:</font> Ka.."
			sleep(15)
			view(8) << "<font color = white>[usr.name]:</font> Me.."
			sleep(16)
			view(8) << "<font color = white>[usr.name]:</font> Ha.."
			sleep(14)
			view(8) << "<font color = white>[usr.name]:</font> Me.."
			sleep(35)
			view(8) << sound('ha.wav')
			view(8) << "<font color = white>[usr.name]:</font> HAAAA!!!"
			usr.overlays -= BBK_charge
			usr.frozen = 1
			usr.doing = 1
			usr.icon_state = "ki wave"
			usr.underlays -= aura_ultimate
			usr.overlays -= new /obj/Overlays/AuraTop
			var/obj/techs/beam/Kamehameha/O = new /obj/techs/beam/Kamehameha/
			O.loc = locate(usr.x, usr.y, usr.z)
			O.Gowner = usr
			O.techdamage = round((usr.ki_skill / usr.ki_skill_max) + usr.ki_max * 0.50)
			O.techname = "Kamehameha"
			O.power = ki_cost
			O.dir = usr.dir
			walk(O,O.dir)
		else
			usr << "You do not have enough ki!"
			usr.doing = 0

mob/learn/
	verb
		Continuous_Kamehameha()
			set category = "Techniques"


			if(usr.doing)
				src << "You are already doing something!"
				return

			if(src.monkey)
				usr << "You cannot use this skill at the moment."
				return

			if(src.wrapped)
				src << "Your ki has been contained in the goo!"
				return


			if(usr.safe)
				return

			if(usr.buku)
				return

			if(usr.dead)
				return

			if(usr.ki_lock)
				src << "Cannot use this Technique at his time"
				return

			if(!usr.pk)
				usr << "You are not a Combatant!"
				return

			for(var/turf/Floors/Safe_Zone/S in view(1))
				if(S in view(8))
					usr << "They are in a Safe Zone!"
					return
			for(var/turf/Planet_Gravitys/Supreme_Kai/A in view(6))
				if(A in view(8))
					usr << "They are in a Safe Zone!"
					return

			for(var/turf/Planet_Gravitys/King_Kai/D in view(6))
				if(D in view(8))
					usr << "They are in a Safe Zone!"
					return




			switch(alert("How Many?","Continuous Kamehameha","3","4","5"))
				if("3")
					Kamehameha_Shoot()
					Cont_Kame()
					Cont_Kame()

				if("4")
					Kamehameha_Shoot()
					Cont_Kame()
					Cont_Kame()
					Cont_Kame()

				if("5")
					Kamehameha_Shoot()
					Cont_Kame()
					Cont_Kame()
					Cont_Kame()
					Cont_Kame()

			src.afk_time = 0


mob
	proc
		Kamehameha_Shoot()
			var/obj/H = new/obj/Kamehameha
			var/ki_damage = round((usr.ki_skill / usr.ki_skill_max) + usr.powerlevel_max * 0.75)
			var/ki_cost = round(src.ki_max * 0.59)

			if(src.ki >= ki_cost)
				if(!src.doing)
					src.ki_lock = 1
					spawn(20) src.ki_lock = 0
					src.doing = 1
					src.ki -= ki_cost
					src.overlays += kamehameha_charge
					view(6) << sound('human_kame.wav')
					view(6) << "<font color = white>[src]:</font> Ka..."
					sleep(20)
					view(6) << "<font color = white>[src]:</font> Me..."
					sleep(20)
					view(6) << "<font color = white>[src]:</font> Ha..."
					sleep(20)
					view(6) << "<font color = white>[src]:</font> ME..."
					sleep(20)
					view(6) << "<font color = white>[src]:</font> HA!!!"
					src.overlays -= kamehameha_charge
					view(6) << sound('human_kameha.wav')
					usr.icon_state = "ki wave"
					sleep(3)
					usr.icon_state = ""
					spawn(5) src.doing = 0
					spawn(5) src.frozen = 0
					if(!H)return
					H.dir = src.dir
					H.loc = src.loc

					while(H)
						step(H,H.dir)
						if(!H)break
						var/turf/T = H.loc
						if(T.density)
							del(H)
							break
						for(var/mob/M as mob in T)
							var/absorb_max = round(M.powerlevel_max)
							var/ki_absorbed = round(M.ki_shield_strength - ki_damage)

							if(M == src)
								continue
							if(!M.dead && !M.safe && M.pk)
								if(M.ki_shield)
									if(ki_absorbed >= 1)
										src << "<font color = #00C3ED>[M]'s Ki Shield Absorbs the attacks damage!"
										M << "<font color = #00C3ED>Your Ki Shield Absorbs [src]'s Attack!"
										Explode(new /Effect/BasicBoom(M.loc,1,3))
										M.powerlevel -= round(ki_absorbed)
										M.ki_shield_strength -= round(ki_damage)
										M.BigKiDeathCheck(src)
										src.doing = 0
										src.frozen = 0
										return
									else
										M << "\red [src]'s Kamehameha slams into you!"
										src <<"\red Your Kamehameha slams into [M]!"
										Explode(new /Effect/BasicBoom(M.loc,1,3))
										M.powerlevel -= round(ki_absorbed)
										M.ki_shield_strength -= round(ki_damage)
										M.BigKiDeathCheck(src)
										src.doing = 0
										src.frozen = 0
										return
								else
									if(M.absorbing)
										if(absorb_max > ki_damage)
											M << "\red [src]'s attacks hits you, but you Absorb the energy!"
											src <<"\red Your Kamehameha is Absorbed by [M]!"
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.ki += ki_damage
											src.doing = 0
											src.frozen = 0
											return
										else
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.powerlevel -= round(ki_damage)
											M << "\red You try to absorb [src]'s Kamehameha, but it is too strong!"
											src <<"\red Your Kamehameha slams into [M]!"
											M.BigKiDeathCheck(src)
											src.doing = 0
											src.frozen = 0
											return

								M << "\red [src.name]'s Kamehameha slams into you"
								Explode(new /Effect/BasicBoom(M.loc,1,3))
								M.powerlevel -= ki_damage
								M.BigKiDeathCheck(src)
							del(H)
						sleep(1)

mob
	proc
		Cont_Kame()
			var/obj/H = new/obj/Kamehameha
			var/ki_damage = round((usr.ki_skill / usr.ki_skill_max) + usr.powerlevel_max * 0.95)
			var/ki_cost = round(src.ki_max * 0.12)

			if(src.ki >= ki_cost)
				if(!src.doing)
					src.ki_lock = 1
					spawn(20) src.ki_lock = 0
					src.doing = 1
					src.ki -= ki_cost
					src.overlays += kamehameha_charge
					view(6) << "<font color = white>[src]:</font> HA!!!"
					src.overlays -= kamehameha_charge
					spawn(5) src.doing = 0
					spawn(5) src.frozen = 0
					if(!H)return
					H.dir = src.dir
					H.loc = src.loc

					while(H)
						step(H,H.dir)
						if(!H)break
						var/turf/T = H.loc
						if(T.density)
							del(H)
							break
						for(var/mob/M as mob in T)
							var/absorb_max = round(M.powerlevel_max)
							var/ki_absorbed = round(M.ki_shield_strength - ki_damage)

							if(M == src)
								continue
							if(!M.dead && !M.safe && M.pk)
								if(M.ki_shield)
									if(ki_absorbed >= 1)
										src << "<font color = #00C3ED>[M]'s Ki Shield Absorbs the attacks damage!"
										M << "<font color = #00C3ED>Your Ki Shield Absorbs [src]'s Attack!"
										Explode(new /Effect/BasicBoom(M.loc,1,3))
										M.powerlevel -= round(ki_absorbed)
										M.ki_shield_strength -= round(ki_damage)
										M.BigKiDeathCheck(src)
										src.doing = 0
										src.frozen = 0
										return
									else
										M << "\red [src]'s Kamehameha slams into you!"
										src <<"\red Your Kamehameha slams into [M]!"
										Explode(new /Effect/BasicBoom(M.loc,1,3))
										M.powerlevel -= round(ki_absorbed)
										M.ki_shield_strength -= round(ki_damage)
										M.BigKiDeathCheck(src)
										src.doing = 0
										src.frozen = 0
										return
								else
									if(M.absorbing)
										if(absorb_max > ki_damage)
											M << "\red [src]'s attacks hits you, but you Absorb the energy!"
											src <<"\red Your Kamehameha is Absorbed by [M]!"
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.ki += ki_damage
											src.doing = 0
											src.frozen = 0
											return
										else
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.powerlevel -= round(ki_damage)
											M << "\red You try to absorb [src]'s Kamehameha, but it is too strong!"
											src <<"\red Your Kamehameha slams into [M]!"
											M.BigKiDeathCheck(src)
											src.doing = 0
											src.frozen = 0
											return

								M << "\red [src.name]'s Kamehameha slams into you"
								Explode(new /Effect/BasicBoom(M.loc,1,3))
								M.powerlevel -= ki_damage
								M.BigKiDeathCheck(src)
							del(H)
						sleep(1)
obj/Kamehameha
	icon = 'Kamehameha.dmi'