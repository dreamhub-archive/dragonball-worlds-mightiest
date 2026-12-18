mob/var/who_delay = 0
mob/var/who_returned = 0
mob/var/AFK = 0
mob/var
    hidden=0
obj
	member_symbol
		icon = 'Member Symbol.dmi'
mob/PC/verb

	Who()
		set category = "Channels"
		var/counteed = 0
		src.afk_time = 0
		src << ""
		for(var/mob/M)
			if(M.client)
				counteed += 1
				src << "Name:<b>\icon[M.icon]<font color = yellow>[M.name]</font> - Key: <font color = red>[M.key]</font> - Race: <font color = green>[M.race]</font></td>"
		src << "Player(s) Online: <font color = white>[counteed]</font>"



mob/PC
	verb
		Online_Enforcers()
			set category = "Channels"
			var/count = 0
			usr << "<font color = blue>~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
			for(var/mob/X in world)
				if(X.GMLevel)
					count += 1
					usr << "<b>\icon[X.icon][X] - [X.GMLevel] - [X.title]"
			usr << "<font color = orange>Enforcers Online: [count]"
			usr << "<font color = blue>~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"





mob
	verb
		Send_File(mob/person in view(usr),filez as file)
			set category = "Channels"
			switch(alert(person,"[usr] is trying to send you [filez].  Do you accept the file?","**File Transfer**","Yes","No"))
				if("Yes")
					alert(usr,"[person] accepted the file","File Accepted")
					person<<ftp(filez)
				if("No")
					alert(usr,"[person] declined the file","File Declined")




mob
	verb
		Screen_size()
			set category = "Channels"
			set name = "Screen Size"
			alert("Your current view is [client.view]. The default view is 8.")//**NOTE**:'5' is the closest to the default view as you can get, IF you don't want to get into fractions.
			switch(input("What Screen size do you want?","Choose your screen size!",) in list("1","2","3","4","5","6","7","8","9","10","Cancel"))
				if("1")
					if(client.view == 1)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 1
				if("2")
					if(client.view == 2)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 2
				if("3")
					if(client.view == 3)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 3
				if("4")
					if(client.view == 4)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 4
				if("5")
					if(client.view == 5)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 5
				if("6")
					if(client.view == 6)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 6
				if("7")
					if(client.view == 7)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 7
				if("8")
					if(client.view == 8)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 8
				if("9")
					if(client.view == 9)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 9
				if("10")
					if(client.view == 10)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 10
				if("Cancel")
					return()

mob/PC/verb

	Dead_On_Earth_Fix()
		set category = "Channels"
		if(usr.dead == 1)
			usr.loc = locate(55,8,3)
			usr.dead = 1
			usr.overlays += usr.halo
		else
			usr << "You are not dead, cannot continue."





mob/PC
	verb
		Fix_Me()
			set category = "Channels"
			switch(input("What do you want to Fix?")in list("Black Screen","Overlays","Underlays","Inventory","Fix Self Training/Resting","Lost Revert/Transform","Fix Focus Training","Fix Dual Train","Fix Regenrate","All","Never Mind"))

				if("Never Mind")
					return

				if("Black Screen")
					usr.client.view = 8
					usr.client.eye = usr
					usr.client.perspective &= ~EYE_PERSPECTIVE
					usr << "Screen repaired."
					return

				if("Inventory")
					usr.Inven()

				if("Overlays")
					usr.Over()
					return

				if("Underlays")
					usr.Under()
					return

				if("Fix Regenerate")
					usr.MR()
					return

				if("Fix Dual Train")
					usr.Fix_DT()
					return

				if("Lost Revert/Transform")
					usr.RT()
					return


				if("Fix Self Training/Resting")
					usr.Fix_ST()
					return

				if("All")
					usr.Fix_All()
					return