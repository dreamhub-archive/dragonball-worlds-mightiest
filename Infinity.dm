turf
	Passages

		I_Guild_Hall

			Enter_Hall
				density = 1

				Enter(mob/PC/M)
					if(M.in_guild)
						if(M.guild_name == "Infinity")
							M.loc = locate(154,240,5)
							M.density = 1
							M.it_blocked = 1
							M.it_lock = 1
						else
							M << "You aren't in the Guild \white <I>Infinity</I>"
					else
						M << "You must be in a Guild to enter the Guild Hall"

			Exit_Hall
				density = 1

				Enter(mob/PC/M)
					M.loc = locate(204,50,1)
					M.density = 1
					M.it_blocked = 0
					M.it_lock = 0



			Enter_Gravity
				density = 1

				Enter(mob/PC/M)
					M.loc = locate(9,243,5)
					M.density = 1

			Exit_Gravity
				density = 1

				Enter(mob/PC/M)
					M.loc = locate(154,245,5)
					M.density = 1



			Enter_Gravity_Gen_II
				density = 1

				Enter(mob/PC/M)
					M.loc = locate(39,243,5)
					M.density = 1

			Exit_Gravity_Gen_II
				density = 1

				Enter(mob/PC/M)
					M.loc = locate(154,245,5)
					M.density = 1
					M.grav = 0



			Enter_Gym
				density = 1

				Enter(mob/PC/M)
					M.loc = locate(65,248,5)
					M.density = 1

			Exit_Gym
				density = 1

				Enter(mob/PC/M)
					M.loc = locate(154,245,5)
					M.density = 1



			Enter_Meeting_Hall
				density = 1

				Enter(mob/PC/M)
					M.loc = locate(121,241,5)
					M.density = 1

			Exit_Meeting_Hall
				density = 1

				Enter(mob/PC/M)
					M.loc = locate(154,245,5)
					M.density = 1



			Enter_Meditation_Hall
				density = 1

				Enter(mob/PC/M)
					M.loc = locate(92,246,5)
					M.density = 1

			Exit_Meditation_Hall
				density = 1

				Enter(mob/PC/M)
					M.loc = locate(154,245,5)
					M.density = 1