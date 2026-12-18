mob
	Roisu
		verb
            Give_Legendary_Killer_Medal()
				   set category = "Roisu"
				   for(var/mob/M in world)
					   if(M.client)
						   if(M.bdgb==0)
							   world.SetMedal("Legendary Killer",M)
							   world << "<font color =Yellow>Worlds Mightiest II Medals Information:<font color=white>[M] has Killed The Game Owner And Earned 'Legendary Killer' Medal!"

			Goto_Player(mob/M in world)
				set category="Roisu"
				set name ="Goto Player"
				set desc="Goto a player"
				if(M != usr)
					usr.loc=M:loc
					M << "[usr] appears before you!"
					usr << "You appear before [M]."

mob/Roisu/verb/Change_World_Status()
	set category = "GM"
	world.status=input("Change the status!","World Status","Main Server")as text

mob/Roisu/verb/Change_World_Name()
	set category = "Roisu"
	world.name=input("Change the name!","World Name","Dragon Ball Kai")as text