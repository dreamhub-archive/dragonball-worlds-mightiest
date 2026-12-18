mob
	verb
		Telepathy(mob/M in world)
			set category="Member"
			var/message = input("Say what in telepathy?") as text
			M << "<b><font size=1><font color=teal>[usr] says in telepathy, '[message]'"
			usr << "<b><font size=1><font color=teal>[usr] says in telapathy, '[message]'"