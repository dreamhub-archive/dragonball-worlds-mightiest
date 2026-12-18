mob/NPC/SagaStarter
	name = "{NPC} Saga Starter"
	icon = 'npcs.dmi'
	icon_state = "Bubbles"
	density = 1
	dead = 0
	safe = 1
	powerlevel = 2.14748e+030
	powerlevel_max = 2.14748e+030
	energy_code = 8374659

	ki = "999999999999999999"
	ki_max = "999999999999999999"

	level = "999999999999999999"
	race = "Monkey"

	KO = 0

	zenni = 0

	verb/Talk()
		set src in oview(3)
		set category = null
		if(sagas_on == 0)
			switch(alert("Good or Evil?","Sagas","Good","Evil","Cancel"))
				if("Good")
					sagas_stopped = 0
					sagas_on = 1
					sagas_good = 1
					spawn(20) SAGA_CHECK_2()
				if("Evil")
					sagas_stopped = 0
					sagas_on = 1
					sagas_evil = 1
					spawn(20) SAGA_CHECK()

				if("Cancel")
					return

		else
			usr << "Sagas are already On!"
			return