mob/learn/verb
	Sense()
		set category = "Techniques"
		for(var/mob/M)
			if(M.client)
				usr <<"<B> <font color = red>Name:</font><font color = #90ee90> [M.name]</font> </b><B> <font size = -1><font color = red>Race:</font><B><font color = #90ee90> [M.race]</font><font color = red><B> Level:</font><B><font color = #90ee90> [M.level]</font><font color = red><B> Location:</font><B><font color = #90ee90> [M.x],[M.y],[M.z]</font><font color = red><B> Powerlevel:</font><font color = #90ee90> [M.powerlevel_max]</B></font>"
