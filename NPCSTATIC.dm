

mob
	NPC

		Vegeta

			name = "{NPC} Vegeta"
			icon = 'npcs.dmi'
			icon_state = "Vegie"
			density = 1
			safe = 1

			powerlevel = 100

			energy_code = 7227361

			New()
				src.CreateName()

			verb
				Talk()
					set category = null
					set src in oview(1)

					if(usr.level >= 950)
						if(!usr.learn_big_bang)
							usr << "<font color = white>Vegeta:</font> Greetings [usr.name]. with your power, i'm sure you can handle this technique?"
							if(usr.tp >= 40)
								usr.learn_big_bang = 1
								usr.tp -= 40
								usr << "<font color = white>Vegeta:</font> Great! You have enough points to learn this move!"
								sleep(10)
								usr << "<center><font color=white>..:: You learned Big Bang Attack ::..</center></font>"
								usr.verbs += new/mob/learn/verb/Big_Bang_Attack
							else
								usr << "<font color=white>Vegeta:</font> Come back with 40 training points and i will teach you this technique!"
								return
						else
							usr << "<font color=white>Vegeta:</font> i have nothing else to teach you."
					else
						usr << "<font color=white>Vegeta:</font> You are not strong enough to learn my technique."
						return
mob
	Monster

		Vegito

			name = "{NPC} Vegito"
			icon = 'Vegito.dmi'
			density = 1
			dead = 0
			safe = 0

			powerlevel = 600000000000
			powerlevel_max = 600000000000

			ki = 500000000000
			ki_max = 500000000000

			speed = 5

			strength = 500000000000
			defence = 50000000000

			critical = 3

			karma = "Good"
			race = "Saiyan"

			level = 95000

			KO = 0

			zenni = 150000

			frozen = 0

			cooldown = 0

			pk = 1

			exp = 1500
			tnl = 1500

			var/mob/PC/P  //set a new var, the path is /mob/PC, and we will name it for easier typing P.
			New()  //This is called when the atom enters the world
				. = ..()
				src.CreateName()
				spawn() //Spawn here to prevent crashing.  If you want it to wait a set amount of time before calling Wander(), then put a number in the middle of the spawn arguments.
					Wander()
			proc/Wander()
				while(src) //While the mob is still here...
					var/Found = FALSE  //False is a predefined variable that means 0.  True means 1.  This is the same as putting var/Found = 0
					for(P in oview(6))  //If there is a PC in the area, as set with the P var above...
						step_towards(src,P)  //Step towards the PC
						Found = TRUE
						break  //This makes it so the mob will chase one person, in one turn.  If you didn't have this, the mob will chase every PC he/she sees before each walking delay.
					if(Found != TRUE)  //If Found is not that of TRUE (If the mob was not found)...
						sleep(10)       //Wait one second
					sleep(10) //Dont do anything for 0.5 seconds

			Bump(mob/M)  //Override this to tell what it does
				if(istype(M,/mob/PC))
					Attack2(M)          //Attack it with a proc that is defined below.

			proc/Attack2(mob/M)      //new proc called attack

				var/attack_text = rand(1,3)
				var/text = ""

				if(attack_text)
					text = "\red [usr] Punches you in the Face!"
				if(attack_text == 2)
					text = "\red [usr] Kicks you in the Chest!"
				if(attack_text == 3)
					text = "\red [usr] Punches you in the Stomach!"

				if(!M)
					return
				if(src.attack_lock)
					return
				if(src.buku)
					return
				if(src.cooldown)
					return
				if(M.buku)
					return
				if(M == src)
					src << "You cannot attack yourself!"
					return
				if(M.safe)
					src << "A force stops you from attacking [M]!"
					return
				if(M.dead && M.race != "Majin")
					src << "They are dead, you cannot attack them!"
					return
				if(M.KO)
					src << "Finish them!"
					return

				// -- Brolly vs Player

				var/attack_power = round(src.strength + (src.powerlevel / 100))
				var/defence_power = M.defence
				var/damage = attack_power - defence_power

				if(damage < 1)
					damage = 1

				if(M.type == /mob/PC)
					if(src.cooldown)
						return
					else
						if(prob(M.dodge))
							flick("attack",usr)
							flick("IT",M)
							M.attacker = src.name
							usr << "\green [M] manages to Dodge your attack"
							usr.cooldown = 1
							spawn(usr.speed * 2) usr.cooldown = 0
							return
						else
							if(prob(M.block))
								flick("attack",usr)
								usr << "\green [M] manage to Block some of your attack"
								M.attacker = src.name
								M.powerlevel -= damage / 4
								M.DeathCheck(src)
								usr.cooldown = 1
								spawn(usr.speed * 2) usr.cooldown = 0
								return
							else
								if(prob(usr.critical))
									flick("attack",usr)
									M << "[text]"
									usr << "\red You hit [M] with a Critical Hit"
									M.attacker = src.name
									M.powerlevel -= (damage * 2)
									M.DeathCheck(src)
									usr.cooldown = 1
									spawn(usr.speed * 2) usr.cooldown = 0
									return
								else
									flick("attack",usr)
									M << "[text]"
									usr << "\red You hit [M]"
									M.attacker = src.name
									M.powerlevel -= damage
									M.DeathCheck(src)
									usr.cooldown = 1
									spawn(usr.speed * 2) usr.cooldown = 0
									return
mob/var/unlock = 0

mob/NPC/

	Goku
		name = "{NPC} Goku"
		icon = 'npcs.dmi'
		icon_state = "Dead Goku"
		density = 1
		doing = 0
		safe = 1

		powerlevel = 100

		energy_code = 2797876

		New()
			src.CreateName()

		verb/Talk()
			set src in oview(1)
			set category = null
			switch(input("Goku: What do you need [usr]?")in list("Unlock Potential","Nothing"))
				if("Unlock Potential")
					if(!usr.unlock)
						usr.unlock = 1
						usr << "<font color = white>Goku:</font> Hmm, I sense a power deep within your soul. Let me unlock it.."
						sleep(50)
						usr << "<font color = white>You feel Goku unlock your potential!"
						sleep(50)
						usr << "<font color = white>Goku:</white> There, do you feel stronger [usr.name]?"
						var/pboost = (4000 * usr.level)
						usr.powerlevel_max += pboost
						usr.ki_max += pboost
						usr.strength_max += pboost
						usr.defence_max += pboost
						usr << "You gain [pboost] Powerlevel!"
						usr << "You gain [pboost] Ki!"
						usr << "You gain [pboost] Strength!"
						usr << "You gain [pboost] Defense!"
						usr.strength = usr.strength_max
						usr.defence = usr.defence_max
						return
					else
						usr << "<font color = white>Goku:</font> Sorry [usr.name] I can only unlock your potential once."
						return

