obj/techs/beam

	layer = MOB_LAYER + 10
	density = 1
	var
		list/trail = new
		first = 0
		power
		b_colour
		Gowner
		techname
		techdamage


	New()
		spawn(15) del src

	Move()
		var/turf/old_loc = src.loc
		var/d = ..()
		spawn()
			spawn(1)
				var/obj/B = new(old_loc)
				B.dir = src.dir
				B.icon = 'blastwavetrail.dmi'
				B.icon_state = src.b_colour
				src.trail += B
			if(!d) return
			if(first==0)
				first=1
				return
			var/obj/O = new(old_loc)
			O.dir = src.dir
			O.icon = src.icon
			O.icon_state = "trail"
			src.trail += O

	Bump(A)
		if(ismob(A))
			walk(src,0)
			var/mob/M = A
			var/mob/O = src.Gowner
			if(M == O || M.dead == 1 || M.safe == 1)
				del src
				return
			var/a_damage = round((M.ki_skill / M.ki_skill_max) + M.ki_max * 0.25)
			var/absorbed = round((M.ki_skill / M.ki_skill_max) + M.ki_max * 0.15)
			var/absorb_max = round(M.powerlevel_max)
			var/ki_absorbed = round(M.ki_shield_strength - techdamage)

			if(techdamage <= 0) techdamage = 0
			if(a_damage <= 0) a_damage = 0
			if(absorbed <= 0) absorbed = 0

			if(!M.dead)
				view(M,8) << "[M.name] is hit by [O.name]'s - [techname] ."

				if(M.ki_shield)
					if(absorbed)
						O << "<font color = #00C3ED>[O.name]'s ki shield absorbs [num2text(absorbed,1000)] damage.</font>"
						M << "<font color = #00C3ED>Your ki shield absorbs [num2text(absorbed,1000)] damage.</font>"
						O << "<font color = red>[O.name] takes [num2text(a_damage,1000)] damage.</font>"
						M << "<font color = red>You take [num2text(a_damage,1000)] damage.</font>"
						M.ki_shield_strength -= absorbed
						M.powerlevel -= a_damage
						O.doing = 0
						O.frozen = 0
						M.BigKiDeathCheck(O)
						del src
						return
					else
						M << "\red [O.name]'s [techname] slams into you!"
						O <<"\red Your [techname] slams into [M]!"
						Explode(new /Effect/BasicBoom(M.loc,1,3))
						M.powerlevel -= round(ki_absorbed)
						M.ki_shield_strength -= round(techdamage)
						M.BigKiDeathCheck(O)
						O.doing = 0
						O.frozen = 0
						del src
						return
				else
					if(M.absorbing)
						if(absorb_max > techdamage)
							M << "\red [O.name]'s attacks hits you, but you Absorb the energy!"
							O <<"\red Your [techname] is Absorbed by [M]!"
							Explode(new /Effect/BasicBoom(M.loc,1,3))
							M.ki += techdamage
							O.doing = 0
							O.frozen = 0
							del src
							return
						else
							Explode(new /Effect/BasicBoom(M.loc,1,3))
							M.powerlevel -= round(techdamage)
							M << "\red You try to absorb [O.name]'s [techname], but it is too strong!"
							O <<"\red Your [techname] slams into [M]!"
							M.BigKiDeathCheck(O)
							O.doing = 0
							O.frozen = 0
							del src
							return

				M << "\red [O.name]'s [techname] slams into you"
				Explode(new /Effect/BasicBoom(M.loc,1,3))
				M.powerlevel -= techdamage
				M.BigKiDeathCheck(O)
				del src
				return


	Del()
		var/mob/O = src.Gowner
		O.frozen = 0
		O.doing = 0
		O.overlays -= icon(src.icon,"charge",src.Gowner)
		O.icon_state = " "
		for(var/obj/o in src.trail)
			del(o)
		..()