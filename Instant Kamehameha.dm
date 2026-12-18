mob/var/instant_kamehameha = 0
mob/var/ik_charge = 'DodonRayCharge.dmi'
mob/var/ik_lock = 0

mob/learn/
	verb
		Instant_Kamehameha(mob/M in oview(6))
			set name = "Instant kamehameha"
			set category = "Techniques"

			if(src.doing)
				src << "You are already doing something!"
				return

			if(src.buku)
				return

			if(M.safe)
				src << "A force stops you from attacking [M]"
				return

			if(src.safe)
				src << "You are currently safe and cannot attack."
				return

			if(src.wrapped)
				src << "Your ki has been contained in the goo!"
				return

			if(src.dead)
				return

			if(src.ki_lock)
				src << "Cannot use this Technique at his time"
				return

			if(src.disk_lock)
				src << "You are recovering from your last blast..."
				return

			if(!M.pk)
				usr << "[M] Must be a combatant to engage in combat with players!"
				return


			if(!src.pk)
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


			src.afk_time = 0

			var/ki_damage = round((usr.ki_skill / usr.ki_skill_max) + usr.powerlevel_max * 0.60)
			var/ki_cost = round(src.ki_max * 0.99)

			if(src.ki >= ki_cost)
				if(!src.doing)
					src.ki_lock = 1
					spawn(70) src.ki_lock = 0
					src.doing = 1
					src.ki -= ki_cost
					src.overlays += ik_charge
					view(6) << "<font color = blue>[src]:</font> Lets see how well you handle this..."
					sleep(10)
					view(6) << "<font color = blue>[src]:</font> Kame!!!"
					sleep(15)
					view(6) << "<font color = blue>[src]:</font> Ha!!!"
					sleep(15)
					view(6) << "<font color = blue>[src]:</font> Me!!!"
					sleep(15)
					src.x = M:x+1
					src.y = M:y
					src.z = M:z
					src.dir = WEST
					view(6) << "<font color = blue>[src]:</font> HA!!!!!!"
					src.overlays -= ik_charge
					missile('FinalKamehameha.dmi', src, M)
					spawn(5) src.doing = 0
					spawn(5) src.frozen = 0
					spawn(150) src.ik_lock = 0

					if(prob(7))
						M.powerlevel = 0
						M << "\blue [usr.name]'s Kamehameha Blows through your Chest!"
						M.SmallKiDeathCheck(src)
						src.doing = 0
						src.frozen = 0
						return
					else
						M.powerlevel -= round(ki_damage)
						M << "\red [usr.name]'s Kamehameha plows into you"
						M.SmallKiDeathCheck(src)
						src.doing = 0
						src.frozen = 0
						return

obj/instant_kame
	icon = 'FinalKamehameha.dmi'





































