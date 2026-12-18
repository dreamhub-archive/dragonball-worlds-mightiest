mob/NPC/Dende
	icon = 'Dende.dmi'

	name = "{NPC} Dende"
	density = 1
	safe = 1

	powerlevel = 100

	energy_code = 6574567

	New()
		src.CreateName()

	verb/Talk()
		set category = null
		set src in oview(1)
		var/percent = usr.powerlevel_max / 30
		var/hurt = round(percent)

		if(usr.powerlevel <= hurt)
			usr << "<font color = white>Dende:</font> Oh [usr.name], those wounds look bad, let me heal you!"
			sleep(15)
			usr << "<font color = #0066FF>Dende puts his hands on your head and you feel much better!"
			sleep(25)
			usr.powerlevel = usr.powerlevel_max
			usr.fatigue = 0
			usr << "<font color = white>Dende:</font> There, I hope that helps you [usr.name]!"
			return
		else
			if(usr.learn_super_rapid_ki_blast == 1)
				usr.verbs += new/mob/learn/verb/Super_Rapid_Ki_Blast()
				usr << "<font color = white>Dende:</font> How are you today [usr.name]?"
				sleep(5)
				usr << "<font color = white>Dende:</font> Before you go [usr.name] here is a new Technique!"
				sleep(5)
				usr << "<font color = white> -- You Learn Super Rapid Ki Blast! --"
				usr.learn_super_rapid_ki_blast = 1
			else
				usr << "<font color = white>Dende:</font> I have nothing else to offer you [usr.name]."
				return

