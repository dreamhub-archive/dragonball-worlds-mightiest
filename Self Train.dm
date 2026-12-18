mob/var
	boxing = 0
	waiting = 0
	one_time = 0
mob/PC/verb/Self_Train()
	set category = "Training"

	if(!src.waiting)
		if(src.boxing)
			src << "<font size=1><B>You have stoped self training."
			src.one_time = 0
			src.boxing = 0
			waiting = 1
			sleep(30)
			waiting = 0
			src.doing = 0
			return
		else
			if(src.doing)
				return
			else

				if(src.fatigue >= src.fatigue_max)
					src << "<font size=1><B>You are too tired to train. Rest!"
					return
				else
					src.boxing = 1
					src.doing = 1
					src.icon_state = "spar fury"
					src << "<font size=1><B>You begin to self train!"
					src.frozen = 1
					src.Self_Train2()
					src.Exp_Check()
					src.one_time = 1
					src.waiting = 1
					sleep(30)
					src.waiting = 0
					return
	else
		src << "You must wait before you can self train again!"

mob/proc/Self_Train2()
	var/zenni_up = src.level/2 + rand(500000,7500000)
	var/exp_bonus = rand(695000,730000)
	var/tps = rand(30000,50000)
	switch(src.mode)
		if(2)
			exp_bonus = rand(734000,7390000)
		if(3)
			exp_bonus = rand(741000,7480000)
		if(4)
			exp_bonus = rand(543000,5540000)
		if(5)
			exp_bonus = rand(550000,57500000)
		if(6)
			exp_bonus = rand(550000,57500000)
		if(7)
			exp_bonus = rand(550000,57500000)

	if(src.boxing == 0)
		src.icon_state = ""
		src.frozen = 0
		return

	else


		if(src.fatigue >= src.fatigue_max)
			src << "<font size=1><B>You are too tired to train. Rest!"
			src.one_time = 0
			src.doing = 0
			src.frozen = 0
			src.boxing = 0
			src.icon_state = ""
			return
		else
			src.exp += exp_bonus
			if(prob(15))
				src.zenni += zenni_up
			if(prob(60))
				if(prob(10))
					src.tp += tps
					src << "\white Training Points + [tps]"

			src.fatigue += rand(2,3)
			if(src.QuiteLevelUp == 1)
				src.Level_Up()
			else
				src.Quiet_Level_Up()
			spawn(15) src.Self_Train2()
			return