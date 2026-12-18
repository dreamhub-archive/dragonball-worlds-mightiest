mob/Guild_Owner/verb/Guild_Summon()
	set category = "Guild"
	set name = "Guild Summon"
	var/list/Menu = list()
	for(var/mob/M in world)
		if(!M.client) continue
		if(M.name != usr.name)
			if(M.in_guild)
				if(M.guild_name_html == usr.guild_name_html)
					Menu.Add(M)
	var/mob/M = input("Summon Who?","Summon") as null | anything in Menu
	if(!M)return
	if(istype(M,/mob))
		if(M.dead == 1)
			alert("You cannot summon him, he is dead")
			return
		else
			M.loc = locate(src.x,src.y-1,src.z)
			M << "[usr.name] has summoned you"
			return

mob/var/Guild_Summon = 0
mob/var/Guild_War = 0
mob/var/warl = 0
var/war_use=0
mob/var/inwar = 0
mob/Guild_Owner/verb/Guild_War()
	set category = "Guild"
	set name = "Guild War"
	var/list/Menu = list()
	for(var/mob/M in world)
		if(!client) continue
		if(M.name != usr.name)
			if(M.guild_leader == 1)
				Menu.Add(M)

	var/mob/M = input("Challenge Who?","Guild War") as null | anything in Menu
	if(!M)return
	if(istype(M,/mob))
		switch(alert(M,"[usr.guild_name_html] is requesting a war with your guild","Guild War","Accept","Refuse"))

			if("Accept")
				usr.loc = locate(0,0,0)
				M.loc = locate(0,0,0)
				usr.opponent = "[M]"
				M.opponent = "[usr]"
				usr.warl = 1
				M.warl = 1
				world << "<font color = red> Guild War:[usr.guild_name_html] Has Declared War On [M.guild_name_html]!"
				return

			if("Refuse")
				usr << "[M.guild_name_html] has refused to go to war"
				return

mob/NPC/Guild_War_Agent
	name = "{NPC} Guild War Agent"
	icon = 'Roshi.dmi'
	density = 1
	safe = 1

	powerlevel = 100

	New()
		src.CreateName()

	verb
		Talk()
			set category = "Actions"
			set src in oview(2)

			switch(alert("Greetings [usr.name]! Want to go back to earth?","Yes","No"))
				if("Yes")
					usr.loc = locate(72,210,1)
					return
				if("No")
					return






