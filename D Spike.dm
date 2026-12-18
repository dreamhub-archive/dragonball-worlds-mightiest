mob/var/DT_charge = 'DeathBeamCharge.dmi'

mob/learn/
	verb
		Dark_Thorn()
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

			if(usr.buku)
				return

			if(src.safe)
				src << "You are currently safe and cannot attack."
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


			DT_Shoot()
			src.afk_time = 0


mob
	proc
		DT_Shoot()
			var/obj/H = new/obj/death_beam4
			var/obj/H2 = new/obj/death_beam4
			var/obj/H3 = new/obj/death_beam4
			var/obj/H4 = new/obj/death_beam4
			var/obj/H5 = new/obj/death_beam4
			var/obj/H6 = new/obj/death_beam4
			var/obj/H7 = new/obj/death_beam4
			var/obj/H8 = new/obj/death_beam4
			var/obj/H9 = new/obj/death_beam4

			var/ki_damage = round((usr.ki_skill / usr.ki_skill_max) + usr.powerlevel_max * 0.60)
			var/ki_cost = round(src.ki_max * 0.99)

			if(src.ki >= ki_cost)
				if(!src.doing)
					src.ki_lock = 1
					spawn(10) src.ki_lock = 0
					src.doing = 1
					src.ki -= ki_cost
					src.overlays += DT_charge
					view(6) << "<font color = white>[src]:</font> Im gonna teach you a lesson....."
					sleep(8)
					view(6) << "<font color = white>[src]:</font> Dark!!!"
					sleep(8)
					view(6) << "<font color = white>[src]:</font> Thorn!!!"
					sleep(8)
					view(6) << "<font color = white>[src]:</font> HA!!!"
					src.overlays -= DT_charge
					usr.icon_state = "ki blast"
					sleep(3)
					usr.icon_state = ""
					spawn(5) src.doing = 0
					spawn(5) src.frozen = 0


					if(src.dir==NORTH)
						H.loc = locate(src.x-1,src.y,src.z)
						H.dir = NORTH
						walk(H,NORTH)
						H2.loc = locate(src.x+1,src.y,src.z)
						H2.dir = NORTH
						walk(H2,NORTH)
						H3.loc = locate(src.x+1,src.y-1,src.z)
						H3.dir = NORTH
						walk(H3,NORTH)
						H4.loc = locate(src.x-1,src.y-1,src.z)
						H4.dir = NORTH
						walk(H4,NORTH)
						H5.loc = locate(src.x,src.y-1,src.z)
						H5.dir = NORTH
						walk(H5,NORTH)
						H6.loc = locate(src.x+1,src.y+1,src.z)
						H6.dir = NORTH
						walk(H6,NORTH)
						H7.loc = locate(src.x-1,src.y+1,src.z)
						H7.dir = NORTH
						walk(H7,NORTH)
						H8.loc = locate(src.x,src.y+1,src.z)
						H8.dir = NORTH
						walk(H8,NORTH)
						H9.loc = locate(src.x,src.y,src.z)
						H9.dir = NORTH
						walk(H9,NORTH)

					if(src.dir==SOUTH)
						H.loc = locate(src.x-1,src.y,src.z)
						H.dir = SOUTH
						walk(H,SOUTH)
						H2.loc = locate(src.x+1,src.y,src.z)
						H2.dir = SOUTH
						walk(H2,SOUTH)
						H3.loc = locate(src.x+1,src.y-1,src.z)
						H3.dir = SOUTH
						walk(H3,SOUTH)
						H4.loc = locate(src.x-1,src.y-1,src.z)
						H4.dir = SOUTH
						walk(H4,SOUTH)
						H5.loc = locate(src.x,src.y-1,src.z)
						H5.dir = SOUTH
						walk(H5,SOUTH)
						H6.loc = locate(src.x+1,src.y+1,src.z)
						H6.dir = SOUTH
						walk(H6,SOUTH)
						H7.loc = locate(src.x-1,src.y+1,src.z)
						H7.dir = SOUTH
						walk(H7,SOUTH)
						H8.loc = locate(src.x,src.y+1,src.z)
						H8.dir = SOUTH
						walk(H8,SOUTH)
						H9.loc = locate(src.x,src.y,src.z)
						H9.dir = SOUTH

					if(src.dir==EAST)
						H.loc = locate(src.x-1,src.y,src.z)
						H.dir = EAST
						walk(H,EAST)
						H2.loc = locate(src.x+1,src.y,src.z)
						H2.dir = EAST
						walk(H2,EAST)
						H3.loc = locate(src.x+1,src.y-1,src.z)
						H3.dir = EAST
						walk(H3,EAST)
						H4.loc = locate(src.x-1,src.y-1,src.z)
						H4.dir = EAST
						walk(H4,EAST)
						H5.loc = locate(src.x,src.y-1,src.z)
						H5.dir = EAST
						walk(H5,EAST)
						H6.loc = locate(src.x+1,src.y+1,src.z)
						H6.dir = EAST
						walk(H6,EAST)
						H7.loc = locate(src.x-1,src.y+1,src.z)
						H7.dir = EAST
						walk(H7,EAST)
						H8.loc = locate(src.x,src.y+1,src.z)
						H8.dir = EAST
						walk(H8,EAST)
						H9.loc = locate(src.x,src.y,src.z)
						H9.dir = EAST
						walk(H9,EAST)

					if(src.dir==WEST)
						H.loc = locate(src.x-1,src.y,src.z)
						H.dir = WEST
						walk(H,WEST)
						H2.loc = locate(src.x+1,src.y,src.z)
						H2.dir = WEST
						walk(H2,WEST)
						H3.loc = locate(src.x+1,src.y-1,src.z)
						H3.dir = WEST
						walk(H3,WEST)
						H4.loc = locate(src.x-1,src.y-1,src.z)
						H4.dir = WEST
						walk(H4,WEST)
						H5.loc = locate(src.x,src.y-1,src.z)
						H5.dir = WEST
						walk(H5,WEST)
						H6.loc = locate(src.x+1,src.y+1,src.z)
						H6.dir = WEST
						walk(H6,WEST)
						H7.loc = locate(src.x-1,src.y+1,src.z)
						H7.dir = WEST
						walk(H7,WEST)
						H8.loc = locate(src.x,src.y+1,src.z)
						H8.dir = WEST
						walk(H8,WEST)
						H9.loc = locate(src.x,src.y,src.z)
						H9.dir = WEST
						walk(H9,WEST)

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
										M << "\red [src]'s Thorn  slams into you!"
										src <<"\red Your Thorn  slams into [M]!"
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
											src <<"\red Your Thorn  is Absorbed by [M]!"
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.ki += ki_damage
											src.doing = 0
											src.frozen = 0
											return
										else
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.powerlevel -= round(ki_damage)
											M << "\red You try to absorb [src]'s Thorn , but it is too strong!"
											src <<"\red Your Thorn  slams into [M]!"
											M.BigKiDeathCheck(src)
											src.doing = 0
											src.frozen = 0
											return

								M << "\red [src.name]'s Thorn  slams into you"
								Explode(new /Effect/BasicBoom(M.loc,1,3))
								M.powerlevel -= ki_damage
								M.BigKiDeathCheck(src)
							del(H)
						sleep(1)

					while(H2)
						step(H2,H2.dir)
						if(!H2)break
						var/turf/T = H2.loc
						if(T.density)
							del(H2)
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
										M << "\red [src]'s Thorn  slams into you!"
										src <<"\red Your Thorn  slams into [M]!"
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
											src <<"\red Your Thorn  is Absorbed by [M]!"
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.ki += ki_damage
											src.doing = 0
											src.frozen = 0
											return
										else
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.powerlevel -= round(ki_damage)
											M << "\red You try to absorb [src]'s Thorn , but it is too strong!"
											src <<"\red Your Thorn  slams into [M]!"
											M.BigKiDeathCheck(src)
											src.doing = 0
											src.frozen = 0
											return

								M << "\red [src.name]'s Thorn  slams into you"
								Explode(new /Effect/BasicBoom(M.loc,1,3))
								M.powerlevel -= ki_damage
								M.BigKiDeathCheck(src)
							del(H2)
						sleep(1)
					while(H3)
						step(H3,H3.dir)
						if(!H3)break
						var/turf/T = H3.loc
						if(T.density)
							del(H3)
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
										M << "\red [src]'s Thorn  slams into you!"
										src <<"\red Your Thorn  slams into [M]!"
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
											src <<"\red Your Thorn  is Absorbed by [M]!"
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.ki += ki_damage
											src.doing = 0
											src.frozen = 0
											return
										else
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.powerlevel -= round(ki_damage)
											M << "\red You try to absorb [src]'s Thorn , but it is too strong!"
											src <<"\red Your Thorn  slams into [M]!"
											M.BigKiDeathCheck(src)
											src.doing = 0
											src.frozen = 0
											return

								M << "\red [src.name]'s Thorn  slams into you"
								Explode(new /Effect/BasicBoom(M.loc,1,3))
								M.powerlevel -= ki_damage
								M.BigKiDeathCheck(src)
							del(H3)
						sleep(1)
					while(H4)
						step(H4,H4.dir)
						if(!H4)break
						var/turf/T = H4.loc
						if(T.density)
							del(H4)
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
										M << "\red [src]'s Thorn  slams into you!"
										src <<"\red Your Thorn  slams into [M]!"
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
											src <<"\red Your Thorn  is Absorbed by [M]!"
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.ki += ki_damage
											src.doing = 0
											src.frozen = 0
											return
										else
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.powerlevel -= round(ki_damage)
											M << "\red You try to absorb [src]'s Thorn , but it is too strong!"
											src <<"\red Your Thorn  slams into [M]!"
											M.BigKiDeathCheck(src)
											src.doing = 0
											src.frozen = 0
											return

								M << "\red [src.name]'s Thorn  slams into you"
								Explode(new /Effect/BasicBoom(M.loc,1,3))
								M.powerlevel -= ki_damage
								M.BigKiDeathCheck(src)
							del(H4)
						sleep(1)
					while(H5)
						step(H5,H5.dir)
						if(!H5)break
						var/turf/T = H5.loc
						if(T.density)
							del(H5)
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
										M << "\red [src]'s Thorn  slams into you!"
										src <<"\red Your Thorn  slams into [M]!"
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
											src <<"\red Your Thorn  is Absorbed by [M]!"
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.ki += ki_damage
											src.doing = 0
											src.frozen = 0
											return
										else
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.powerlevel -= round(ki_damage)
											M << "\red You try to absorb [src]'s Thorn , but it is too strong!"
											src <<"\red Your Thorn  slams into [M]!"
											M.BigKiDeathCheck(src)
											src.doing = 0
											src.frozen = 0
											return

								M << "\red [src.name]'s Thorn  slams into you"
								Explode(new /Effect/BasicBoom(M.loc,1,3))
								M.powerlevel -= ki_damage
								M.BigKiDeathCheck(src)
							del(H5)
						sleep(1)
					while(H6)
						step(H6,H6.dir)
						if(!H6)break
						var/turf/T = H6.loc
						if(T.density)
							del(H6)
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
										M << "\red [src]'s Thorn  slams into you!"
										src <<"\red Your Thorn  slams into [M]!"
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
											src <<"\red Your Thorn  is Absorbed by [M]!"
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.ki += ki_damage
											src.doing = 0
											src.frozen = 0
											return
										else
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.powerlevel -= round(ki_damage)
											M << "\red You try to absorb [src]'s Thorn , but it is too strong!"
											src <<"\red Your Thorn  slams into [M]!"
											M.BigKiDeathCheck(src)
											src.doing = 0
											src.frozen = 0
											return

								M << "\red [src.name]'s Thorn  slams into you"
								Explode(new /Effect/BasicBoom(M.loc,1,3))
								M.powerlevel -= ki_damage
								M.BigKiDeathCheck(src)
							del(H6)
						sleep(1)
					while(H7)
						step(H7,H7.dir)
						if(!H7)break
						var/turf/T = H7.loc
						if(T.density)
							del(H7)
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
										M << "\red [src]'s Thorn  slams into you!"
										src <<"\red Your Thorn  slams into [M]!"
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
											src <<"\red Your Thorn  is Absorbed by [M]!"
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.ki += ki_damage
											src.doing = 0
											src.frozen = 0
											return
										else
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.powerlevel -= round(ki_damage)
											M << "\red You try to absorb [src]'s Thorn , but it is too strong!"
											src <<"\red Your Thorn  slams into [M]!"
											M.BigKiDeathCheck(src)
											src.doing = 0
											src.frozen = 0
											return

								M << "\red [src.name]'s Thorn  slams into you"
								Explode(new /Effect/BasicBoom(M.loc,1,3))
								M.powerlevel -= ki_damage
								M.BigKiDeathCheck(src)
							del(H7)
						sleep(1)
					while(H8)
						step(H8,H8.dir)
						if(!H8)break
						var/turf/T = H8.loc
						if(T.density)
							del(H8)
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
										M << "\red [src]'s Thorn  slams into you!"
										src <<"\red Your Thorn  slams into [M]!"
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
											src <<"\red Your Thorn  is Absorbed by [M]!"
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.ki += ki_damage
											src.doing = 0
											src.frozen = 0
											return
										else
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.powerlevel -= round(ki_damage)
											M << "\red You try to absorb [src]'s Thorn , but it is too strong!"
											src <<"\red Your Thorn  slams into [M]!"
											M.BigKiDeathCheck(src)
											src.doing = 0
											src.frozen = 0
											return

								M << "\red [src.name]'s Thorn  slams into you"
								Explode(new /Effect/BasicBoom(M.loc,1,3))
								M.powerlevel -= ki_damage
								M.BigKiDeathCheck(src)
							del(H8)
						sleep(1)
					while(H9)
						step(H9,H9.dir)
						if(!H9)break
						var/turf/T = H9.loc
						if(T.density)
							del(H9)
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
										M << "\red [src]'s Thorn  slams into you!"
										src <<"\red Your Thorn  slams into [M]!"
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
											src <<"\red Your Thorn  is Absorbed by [M]!"
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.ki += ki_damage
											src.doing = 0
											src.frozen = 0
											return
										else
											Explode(new /Effect/BasicBoom(M.loc,1,3))
											M.powerlevel -= round(ki_damage)
											M << "\red You try to absorb [src]'s Thorn , but it is too strong!"
											src <<"\red Your Thorn  slams into [M]!"
											M.BigKiDeathCheck(src)
											src.doing = 0
											src.frozen = 0
											return

								M << "\red [src.name]'s Thorn slams into you"
								Explode(new /Effect/BasicBoom(M.loc,1,3))
								M.powerlevel -= ki_damage
								M.BigKiDeathCheck(src)
							del(H9)
						sleep(1)

obj/death_beam4
	icon = 'Hell Flash3.dmi'
