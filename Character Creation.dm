#if !defined(SUPER_NEW)
#define SUPER_NEW "New Character"
#endif
#if !defined(SUPER_LOAD)
#define SUPER_LOAD "Load Character"
#endif
#if !defined(SUPER_QUIT)
#define SUPER_QUIT "Quit"
#endif

mob/var/save_file_1 = 0
mob/var/save_file_2 = 0
mob/var/save_file_3 = 0
var/list/Name = list()

var/list/HTML_TAGS = list ("<",">")
mob/proc/Check_For_Tagilitys(T as text,var/list/L)
	for(var/V in L)
		if(findtext(T,V))
			return TRUE

var/list/NUM_TAGS = list ("1,2,3,4,5,6,7,8,9")
mob/proc/Check_For_Nums(T as text,var/list/L)
	for(var/V in L)
		if(findtext(T,V))
			return TRUE

var/list/SYM_TAGS = list ("!","@","#","$","%","^","&","*","(",")","-","_","+","=","(",")","{","}",";",":","'","<",">",",",".","?","/","[","]")
mob/proc/Check_For_Syms(T as text,var/list/L)
	for(var/V in L)
		if(findtext(T,V))
			return TRUE

mob/Guest
	Login()
/*		if(src.key != "Eragon93" && src.key != "Piccolo 3" && src.key != "EBOK" && src.key != "Dragon45" && src.key != "Real-Nyhomeboy14" && src.key != "Steva" && src.key != "Cloud144" && src.key != "Faxelflever1" && src.key != "Kidus" && src.key != "Wickedinuyasha" && src.key != "Tinzo" && src.key != "Teen Goku 17" && src.key != "Sicafoose" && src.key != "Slayer 200" && src.key != "Jurell" && src.key != "Kenny1256" && src.key != "JayDee09"&& src.key != "Slayer 300" && src.key != "Super fatness face")
			src << "<B><font color = red>Sorry, the Server is currently administration only. Public testing will take place on april 1st 2007."
			login_attempts ++
			//world << "<font color = #F9DB13>Client Information: <font color = white>[src] has tried to connect to the test server. Total Login attempts : [login_attempts]"
			//sleep(7)
			del(src)

*/
		src << browse(PlayerRules)

		src.verbs -= new/mob/verb/OOC
		src.verbs -= new/mob/verb/Say
		src.title_music()
		if(src.client.key == "Guest") //Here's the line's to stop the Runtime Error - Fixed by Hant Teath
			del(src.client)

//		if(src.client.byond_version < 349)
//			src << "\red You BYOND Version: [src.client.byond_version] is out of Date! Please upgrade to the latest Version: 348!"
//			del(src.client)
		if(prob(20))
			src.loc = locate(88,24,3)
		if(prob(20))
			src.loc = locate(88,24,3)
		if(prob(20))
			src.loc = locate(88,24,3)
		if(prob(20))
			src.loc = locate(88,24,3)
		if(prob(20))
			src.loc = locate(88,24,3)


		Start

		switch(alert("Welcome to Dragon Ball Kai Worlds Mightiest II","Dragon Ball Kai Worlds Mightiest II","New Character","Load Character","Delete Character"))

			if("New Character")
				var/del_name = ""

				switch(alert("Which Slot do you wish to Select?","","Slot 1","Slot 2","Slot 3"))

					if("Slot 1")
						if(fexists("Player Saves/[src.client.ckey]/Save File 1.sav"))
							switch(alert("You already have a Character on Slot 1. Overwrite it?","","Yes","No"))
								if("Yes")
									var/savefile/Load = new("Player Saves/[src.client.ckey]/Save File 1.sav")
									Load["Name"] >> del_name
									var/savefile/N = new("World Save Files/Player Names.sav")
									Name.Remove(ckey(del_name))
									N["Name"] << Name
									fdel("Player Saves/[src.client.ckey]/Save File 1.sav")
									src.save_file_1 = 1
									Create()
								else
									goto Start
									return
						else
							src.save_file_1 = 1
							Create()
					if("Slot 2")
						if(fexists("Player Saves/[src.client.ckey]/Save File 2.sav"))
							switch(alert("You already have a Character on Slot 2. Overwrite it?","","Yes","No"))
								if("Yes")
									var/savefile/Load = new("Player Saves/[src.client.ckey]/Save File 2.sav")
									Load["Name"] >> del_name
									var/savefile/N = new("World Save Files/Player Names.sav")
									Name.Remove(ckey(del_name))
									N["Name"] << Name
									fdel("Player Saves/[src.client.ckey]/Save File 2.sav")
									src.save_file_2 = 1
									Create()
								else
									goto Start
									return
						else
							src.save_file_2 = 1
							Create()
					if("Slot 3")
						if(fexists("Player Saves/[src.client.ckey]/Save File 3.sav"))
							switch(alert("You already have a Character on Slot 3. Overwrite it?","","Yes","No"))
								if("Yes")
									var/savefile/Load = new("Player Saves/[src.client.ckey]/Save File 3.sav")
									Load["Name"] >> del_name
									var/savefile/N = new("World Save Files/Player Names.sav")
									Name.Remove(ckey(del_name))
									N["Name"] << Name
									fdel("Player Saves/[src.client.ckey]/Save File 3.sav")
									src.save_file_3 = 1
									Create()
								else
									goto Start
									return
						else
							src.save_file_3 = 1
							Create()

			if("Load Character")
				switch(alert("Which Slot do you wish to Select?","","Slot 1","Slot 2","Slot 3"))

					if("Slot 1")
						if(fexists("Player Saves/[src.client.ckey]/Save File 1.sav"))
							usr.save_file_1 = 1
							usr.client.Load_1()
							src.AddName()	//proc found in Procedures.dm
						else
							alert("No Saved File Found!")
							sleep(5)
							goto Start
							return
					if("Slot 2")
						if(fexists("Player Saves/[src.client.ckey]/Save File 2.sav"))
							usr.save_file_2 = 1
							usr.client.Load_1()
							src.AddName()	//proc found in Procedures.dm
						else
							alert("No Saved File Found!")
							sleep(5)
							goto Start
							return
					if("Slot 3")
						if(fexists("Player Saves/[src.client.ckey]/Save File 3.sav"))
							usr.save_file_3 = 1
							usr.client.Load_1()
							src.AddName()	//proc found in Procedures.dm
						else
							alert("No Saved File Found!")
							sleep(5)
							goto Start
							return


			if("Delete Character")
				var/del_name = ""
				switch(alert("Which Slot do you wish to Delete?","","Slot 1","Slot 2","Slot 3"))

					if("Slot 1")
						switch(alert("Are you Sure?","","Yes","No"))
							if("Yes")
								if(fexists("Player Saves/[src.client.ckey]/Save File 1.sav"))
									var/savefile/Load = new("Player Saves/[src.client.ckey]/Save File 1.sav")
									Load["Name"] >> del_name
									var/savefile/N = new("World Save Files/Player Names.sav")
									Name.Remove(ckey(del_name))
									N["Name"] << Name
									fdel("Player Saves/[src.client.ckey]/Save File 1.sav")
									goto Start
								else
									alert("No Saved File Found!")
									sleep(5)
									goto Start
							else
								goto Start
								return
					if("Slot 2")
						switch(alert("Are you Sure?","","Yes","No"))
							if("Yes")
								if(fexists("Player Saves/[src.client.ckey]/Save File 2.sav"))
									var/savefile/Load = new("Player Saves/[src.client.ckey]/Save File 2.sav")
									Load["Name"] >> del_name
									var/savefile/N = new("World Save Files/Player Names.sav")
									Name.Remove(ckey(del_name))
									N["Name"] << Name
									fdel("Player Saves/[src.client.ckey]/Save File 2.sav")
								else
									alert("No Saved File Found!")
									sleep(5)
									goto Start
							else
								goto Start
								return
					if("Slot 3")
						switch(alert("Are you Sure?","","Yes","No"))
							if("Yes")
								if(fexists("Player Saves/[src.client.ckey]/Save File 3.sav"))
									var/savefile/Load = new("Player Saves/[src.client.ckey]/Save File 3.sav")
									Load["Name"] >> del_name
									var/savefile/N = new("World Save Files/Player Names.sav")
									Name.Remove(ckey(del_name))
									N["Name"] << Name
									fdel("Player Saves/[src.client.ckey]/Save File 3.sav")
								else
									alert("No Saved File Found!")
									sleep(10)
									goto Start
							else
								goto Start
								return
		..()

	proc
		Create()
			var/mob/mobcreation
			var/newname = null
			var/config = "065-090&097-122&095&032"

			while(!asciifilter(newname,config)||newname == null)newname = input("Choose Your Name","Name",src.key) as text

			if(ckey(newname) in Name)
				alert("This name is already in use. Try again please,")
				Create()

			if(lentext(newname) > 20)
				alert("Your name can not exceed 20 characters.")
				Create()

			if(isnull(newname) | newname == "" | !newname)
				alert("Your name may not be blank.")
				Create()

			if(Check_For_Tagilitys(newname,HTML_TAGS) == TRUE)
				alert("Your name may not have tagilitys of html in it.")
				Create()

			if(Check_For_Nums(newname,NUM_TAGS) == TRUE)
				alert("Your name may not have numbers in it.")
				Create()

			if(Check_For_Syms(newname,SYM_TAGS) == TRUE)
				alert("Your name may not have symbols in it.")
				Create()

			else

				newname = html_encode(newname)
				var/race = input("What were you born as?","Choose a Birth Race") in list ("Female Kai","KooG KinG","Mystic Roisu","Saibaman","Kai","Bio-Android","Changling","Half Saiyan","Human","Majin","Namek","Saiyan","Tuffle","Android","Demon","Dark Angel","Bojack","Unknown","Legendary saiyan","Bio Warrior","Cooler","Dragon","Cyborg","Death Angel","Hatchhyack","Hybrid","Makenshi","Uub","Konats")
				switch(race)


					if("Namek")
						mobcreation = new /mob/PC()
						if(prob(33))
							switch(alert("Do you wish to be born as a Dark Namek?","Race","Yes","No"))
								if("Yes")
									alert("The evil part of your origional self has now appeared... Bring onto the world your unstoppable POWER!")
									alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
									mobcreation.race = "Dark Namek"
									mobcreation.icon = 'DarkNamek - Normal.dmi'
									mobcreation.powerlevel = 100000000
									mobcreation.powerlevel_max = 100000000
									mobcreation.strength = 100000000
									mobcreation.strength_max = 100000000
									mobcreation.ki = 100000000
									mobcreation.ki_max = 100000000
									mobcreation.defence = 100000000
									mobcreation.defence_max = 100000000
									mobcreation.contents += new/obj/Transform/Transform
									mobcreation.Karma()
								if("No")
									alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
									alert("You are Born as a Namek, an Ancient Wise and Powerfull race, you will become a force to be reckoned with!")
									mobcreation.race = "Namek"
									mobcreation.icon = 'Namek - Normal.dmi'
									mobcreation.powerlevel = 200
									mobcreation.powerlevel_max = 200
									mobcreation.strength = 200
									mobcreation.strength_max = 200
									mobcreation.ki = 200
									mobcreation.ki_max = 200
									mobcreation.defence = 200
									mobcreation.defence_max = 200
									mobcreation.contents += new/obj/Transform/Transform
									mobcreation.Karma()
						else
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							alert("You are Born as a Namek, an Ancient Wise and Powerfull race, you will become a force to be reckoned with!")
							mobcreation.race = "Namek"
							mobcreation.icon = 'Namek - Normal.dmi'
							mobcreation.powerlevel = 200
							mobcreation.powerlevel_max = 200
							mobcreation.strength = 200
							mobcreation.strength_max = 200
							mobcreation.ki = 200
							mobcreation.ki_max = 200
							mobcreation.defence = 200
							mobcreation.defence_max = 200
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.Karma()

					if("Majin")
						if(prob(1))
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							alert("By Chance you were allowed to grow in power in your egg longer than most.")
							alert("This Race Is Buged And Will BE Fixed Do Not Abuse Or Your Ass Will Be BANNED! Have Fun! :)")
							mobcreation = new /mob/PC()
							mobcreation.race = "Majin"
							mobcreation.icon = 'MajinForm1.dmi'
							mobcreation.karma = "Evil"
							mobcreation.powerlevel = 100000000
							mobcreation.powerlevel_max = 100000000
							mobcreation.strength = 100000000
							mobcreation.strength_max = 100000000
							mobcreation.ki = 100000000
							mobcreation.ki_max = 100000000
							mobcreation.defence = 100000000
							mobcreation.defence_max = 100000000
							mobcreation.contents += new/obj/Techniques/Majin/Regenerate
							mobcreation.contents += new/obj/Techniques/Majin/Fat_Wrap
						else
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							alert("You were hatched from your egg early.")
							alert("This Race Is Buged And Will BE Fixed Do Not Abuse Or Your Ass Will Be BANNED! Have Fun! :)")
							mobcreation = new /mob/PC()
							mobcreation.race = "Majin"
							mobcreation.icon = 'MajinForm1.dmi'
							mobcreation.karma = "Evil"
							mobcreation.powerlevel = 200
							mobcreation.powerlevel_max = 200
							mobcreation.strength = 200
							mobcreation.strength_max = 200
							mobcreation.ki = 200
							mobcreation.ki_max = 200
							mobcreation.defence = 200
							mobcreation.defence_max = 200
							mobcreation.contents += new/obj/Techniques/Majin/Regenerate
							mobcreation.contents += new/obj/Techniques/Majin/Fat_Wrap

					if("Demon")
						if(prob(1))
							alert("Your demonic powers are greater than most.")
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							mobcreation = new /mob/PC()
							mobcreation.race = "Demon"
							mobcreation.icon = 'DemonForm1.dmi'
							mobcreation.karma = "Evil"
							mobcreation.karma_rating = 25
							mobcreation.powerlevel = 100000000
							mobcreation.powerlevel_max = 100000000
							mobcreation.strength = 100000000
							mobcreation.strength_max = 100000000
							mobcreation.ki = 100000000
							mobcreation.ki_max = 100000000
							mobcreation.defence = 100000000
							mobcreation.defence_max = 100000000
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.contents += new/obj/Transform/Revert
							mobcreation.verbs += new/mob/learn/verb/Demon_Ki_Blast
						else
							alert("You were brought into this world prematurely.")
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							mobcreation = new /mob/PC()
							mobcreation.race = "Demon"
							mobcreation.icon = 'DemonForm1.dmi'
							mobcreation.karma = "Evil"
							mobcreation.karma_rating = 25
							mobcreation.powerlevel = 200
							mobcreation.powerlevel_max = 200
							mobcreation.strength = 200
							mobcreation.strength_max = 200
							mobcreation.ki = 200
							mobcreation.ki_max = 200
							mobcreation.defence = 200
							mobcreation.defence_max = 200
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.contents += new/obj/Transform/Revert
							mobcreation.verbs += new/mob/learn/verb/Demon_Ki_Blast

					if("Changling")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						mobcreation = new /mob/PC()
						mobcreation.race = "Changling"
						mobcreation.icon = 'Changling - Form 1.dmi'
						mobcreation.karma = "Evil"
						mobcreation.powerlevel = 250
						mobcreation.powerlevel_max = 250
						mobcreation.strength = 10
						mobcreation.strength_max = 10
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert

					if("Saiyan")
						if(prob(1))
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							alert("By Chance you were Born as an Ultimate Class Warrior, your starting stats are larger than most.")
							mobcreation = new /mob/PC()
							if(prob(30))
								mobcreation.rage_chromosome = 1
							else
								mobcreation.train_chromosome = 1
							mobcreation.race = "Saiyan"
							mobcreation.powerlevel = 100000000
							mobcreation.powerlevel_max = 100000000
							mobcreation.strength = 100000000
							mobcreation.strength_max = 100000000
							mobcreation.ki = 100000000
							mobcreation.ki_max = 100000000
							mobcreation.defence = 100000000
							mobcreation.defence_max = 100000000
							mobcreation.overlays += tail
							mobcreation.Skin()
							mobcreation.Hair()
							mobcreation.Karma()
						else
							if(prob(2))
								alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
								alert("By Chance you were Born as a Master Class Warrior, your starting stats are larger than most.")
								mobcreation = new /mob/PC()
								if(prob(30))
									mobcreation.rage_chromosome = 1
								else
									mobcreation.train_chromosome = 1
								mobcreation.race = "Saiyan"
								mobcreation.powerlevel = 50000000
								mobcreation.powerlevel_max = 50000000
								mobcreation.strength = 50000000
								mobcreation.strength_max = 50000000
								mobcreation.ki = 50000000
								mobcreation.ki_max = 50000000
								mobcreation.defence = 50000000
								mobcreation.defence_max = 50000000
								mobcreation.overlays += tail
								mobcreation.Skin()
								mobcreation.Hair()
								mobcreation.Karma()
							else
								if(prob(3))
									alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
									alert("By Chance you were Born as a High Class Warrior, your starting stats are larger than most.")
									mobcreation = new /mob/PC()
									if(prob(30))
										mobcreation.rage_chromosome = 1
									else
										mobcreation.train_chromosome = 1
									mobcreation.race = "Saiyan"
									mobcreation.powerlevel = 10000000
									mobcreation.powerlevel_max = 10000000
									mobcreation.strength = 10000000
									mobcreation.strength_max = 10000000
									mobcreation.ki = 10000000
									mobcreation.ki_max = 10000000
									mobcreation.defence = 10000000
									mobcreation.defence_max = 10000000
									mobcreation.overlays += tail
									mobcreation.Skin()
									mobcreation.Hair()
									mobcreation.Karma()
								else
									if(prob(4))
										alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
										alert("By Chance you were Born as a Medium Class Warrior, your starting stats are larger than most.")
										mobcreation = new /mob/PC()
										if(prob(30))
											mobcreation.rage_chromosome = 1
										else
											mobcreation.train_chromosome = 1
										mobcreation.race = "Saiyan"
										mobcreation.powerlevel = 5000000
										mobcreation.powerlevel_max = 5000000
										mobcreation.strength = 5000000
										mobcreation.strength_max = 5000000
										mobcreation.ki = 5000000
										mobcreation.ki_max =5000000
										mobcreation.defence = 5000000
										mobcreation.defence_max = 5000000
										mobcreation.overlays += tail
										mobcreation.Skin()
										mobcreation.Hair()
										mobcreation.Karma()
									else
										alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
										alert("You are Born as a Low Class Warrior.")
										mobcreation = new /mob/PC()
										if(prob(30))
											mobcreation.rage_chromosome = 1
										else
											mobcreation.train_chromosome = 1
										mobcreation.race = "Saiyan"
										mobcreation.powerlevel = 200
										mobcreation.powerlevel_max = 200
										mobcreation.strength = 200
										mobcreation.strength_max = 200
										mobcreation.ki = 200
										mobcreation.ki_max =200
										mobcreation.defence = 200
										mobcreation.defence_max = 200
										mobcreation.overlays += tail
										mobcreation.Skin()
										mobcreation.Hair()
										mobcreation.Karma()


					if("Tuffle")
						if(prob(1))
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							alert("You managed to infect someone more powerful than most other tuffles.")
							mobcreation = new /mob/PC()
							mobcreation.race = "Tuffle"
							mobcreation.icon = 'Bebi - Form 1.dmi'
							mobcreation.karma = "Evil"
							mobcreation.powerlevel = 100000000
							mobcreation.powerlevel_max = 100000000
							mobcreation.strength = 100000000
							mobcreation.strength_max = 100000000
							mobcreation.ki = 100000000
							mobcreation.ki_max = 100000000
							mobcreation.defence = 100000000
							mobcreation.defence_max = 100000000
							mobcreation.upkeep = 5
							mobcreation.contents += new/obj/Techniques/Tuffle/Absorb
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.contents += new/obj/Transform/Revert
						else
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							alert("You managed to infect someone who was relatively weak.")
							mobcreation = new /mob/PC()
							mobcreation.race = "Tuffle"
							mobcreation.icon = 'Bebi - Form 1.dmi'
							mobcreation.karma = "Evil"
							mobcreation.powerlevel = 200
							mobcreation.powerlevel_max = 200
							mobcreation.strength = 200
							mobcreation.strength_max = 200
							mobcreation.ki = 200
							mobcreation.ki_max = 200
							mobcreation.defence = 200
							mobcreation.defence_max = 200
							mobcreation.upkeep = 5
							mobcreation.contents += new/obj/Techniques/Tuffle/Absorb
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.contents += new/obj/Transform/Revert

					if("Saibaman")
						if(prob(1))
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							alert("You are created and not born, your powers rival the best there is.")
							mobcreation = new /mob/PC()
							mobcreation.race = "Saibaman"
							mobcreation.icon = 'Saibaman - Form 1.dmi'
							mobcreation.karma = "Evil"
							mobcreation.powerlevel = 100000000
							mobcreation.powerlevel_max = 100000000
							mobcreation.strength = 100000000
							mobcreation.strength_max = 100000000
							mobcreation.ki = 100000000
							mobcreation.ki_max = 100000000
							mobcreation.defence = 100000000
							mobcreation.defence_max = 100000000
							mobcreation.upkeep = 5
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.contents += new/obj/Transform/Revert
						else
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							alert("You start off weak, but your powers will be one of the most re-veered.")
							mobcreation = new /mob/PC()
							mobcreation.race = "Saibaman"
							mobcreation.icon = 'Saibaman - Form 1.dmi'
							mobcreation.karma = "Evil"
							mobcreation.powerlevel = 200
							mobcreation.powerlevel_max = 200
							mobcreation.strength = 200
							mobcreation.strength_max = 200
							mobcreation.ki = 200
							mobcreation.ki_max = 200
							mobcreation.defence = 200
							mobcreation.defence_max = 200
							mobcreation.upkeep = 5
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.contents += new/obj/Transform/Revert

					if("Bio-Android")
						if(prob(1))
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							alert("You managed to Absorb more humans than most other Bio Androids.")
							mobcreation = new /mob/PC()
							mobcreation.race = "Bio-Android"
							mobcreation.icon = 'Bio Android - Form 1.dmi'
							mobcreation.karma = "Evil"
							mobcreation.powerlevel = 100000000
							mobcreation.powerlevel_max = 100000000
							mobcreation.strength = 100000000
							mobcreation.strength_max = 100000000
							mobcreation.ki = 100000000
							mobcreation.ki_max = 100000000
							mobcreation.defence = 100000000
							mobcreation.defence_max = 100000000
							mobcreation.upkeep = 5
							mobcreation.contents += new/obj/Techniques/Bio_Android/Absorb
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.contents += new/obj/Transform/Revert
							mobcreation.verbs += new/mob/learn/verb/Distructo_Disk
						else
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							alert("You didn't manage to Absorb many humans before arriving.")
							mobcreation = new /mob/PC()
							mobcreation.race = "Bio-Android"
							mobcreation.icon = 'Bio Android - Form 1.dmi'
							mobcreation.karma = "Evil"
							mobcreation.powerlevel = 200
							mobcreation.powerlevel_max = 200
							mobcreation.strength = 200
							mobcreation.strength_max = 200
							mobcreation.ki = 200
							mobcreation.ki_max = 200
							mobcreation.defence = 200
							mobcreation.defence_max = 200
							mobcreation.upkeep = 5
							mobcreation.contents += new/obj/Techniques/Bio_Android/Absorb
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.contents += new/obj/Transform/Revert
							mobcreation.verbs += new/mob/learn/verb/Distructo_Disk


					if("Android")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						mobcreation = new /mob/PC()
						mobcreation.race = "Android"
						mobcreation.karma = "Evil"
						mobcreation.powerlevel = 250
						mobcreation.powerlevel_max = 250
						mobcreation.verbs += new/mob/learn/verb/Ki_Absorb
						mobcreation.verbs += new/mob/learn/verb/Scan
						mobcreation.verbs += new/mob/learn/verb/Self_Destruct
						mobcreation.learn_absorb = 1
						mobcreation.learn_scan = 1
						mobcreation.learn_selfdestruct = 1
						mobcreation.Skin()
						mobcreation.Hair()

					if("Half Saiyan")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						mobcreation = new /mob/PC()
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert
						mobcreation.race = "Half Saiyan"
						mobcreation.powerlevel = 150
						mobcreation.powerlevel_max = 150
						mobcreation.strength = 10
						mobcreation.strength_max = 10
						mobcreation.defence = 10
						mobcreation.defence_max = 10
						mobcreation.Skin()
						mobcreation.Hair()
						mobcreation.Karma()

					if("Human")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						mobcreation = new /mob/PC()
						mobcreation.race = "Human"
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert
						mobcreation.verbs += new/mob/learn/verb/Distructo_Disk
						mobcreation.ki = 75
						mobcreation.ki_max = 75
						mobcreation.strength = 15
						mobcreation.strength_max = 15
						mobcreation.defence = 15
						mobcreation.defence_max = 15
						mobcreation.Skin()
						mobcreation.Hair()
						mobcreation.Karma()

					if("Dark Angel")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						mobcreation = new /mob/PC()
						mobcreation.race = "Dark Angel"
						mobcreation.icon = 'dark angel.dmi'
						mobcreation.karma = "Evil"
						mobcreation.karma_rating = 50
						mobcreation.powerlevel = 250
						mobcreation.powerlevel_max = 250
						mobcreation.strength = 10
						mobcreation.strength_max = 10
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert

					if("Uub")
						mobcreation = new /mob/PC()
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert
						mobcreation.race = "Uub"
						mobcreation.icon = 'Uub.dmi'
						mobcreation.powerlevel = 150
						mobcreation.powerlevel_max = 150
						mobcreation.strength = 10
						mobcreation.strength_max = 10
						mobcreation.defence = 10
						mobcreation.defence_max = 10
						mobcreation.Karma()
					if("Konats")
						mobcreation = new /mob/PC()
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert
						mobcreation.icon = 'Konats.dmi'
						mobcreation.race = "Konats"
						mobcreation.powerlevel = 150
						mobcreation.powerlevel_max = 150
						mobcreation.strength = 10
						mobcreation.strength_max = 10
						mobcreation.defence = 10
						mobcreation.defence_max = 10
						mobcreation.Karma()

					if("Bojack")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						mobcreation = new /mob/PC()
						mobcreation.race = "Bojack"
						mobcreation.icon = 'Bojack.dmi'
						mobcreation.karma = "Evil"
						mobcreation.karma_rating = 25
						mobcreation.powerlevel = 250
						mobcreation.powerlevel_max = 250
						mobcreation.strength = 10
						mobcreation.strength_max = 10
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert

					if("Unknown")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						mobcreation = new /mob/PC()
						mobcreation.race = "Unknown"
						mobcreation.icon = 'New Race Normal Form.dmi'
						mobcreation.karma = "Evil"
						mobcreation.karma_rating = 25
						mobcreation.powerlevel = 250
						mobcreation.powerlevel_max = 250
						mobcreation.strength = 10
						mobcreation.strength_max = 10
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert

					if("Legendary saiyan")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						mobcreation = new /mob/PC()
						mobcreation.race = "Legendary Saiyan"
						mobcreation.icon = 'LSSJ.dmi'
						mobcreation.karma = "Evil"
						mobcreation.karma_rating = 25
						mobcreation.powerlevel = 250
						mobcreation.powerlevel_max = 250
						mobcreation.strength = 10
						mobcreation.strength_max = 10
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert

					if("Kai")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						mobcreation = new /mob/PC()
						mobcreation.race = "Kai"
						mobcreation.icon = 'Kai - Normal.dmi'
						mobcreation.karma = "Good"
						mobcreation.karma_rating = 100
						mobcreation.powerlevel = 250
						mobcreation.powerlevel_max = 250
						mobcreation.strength = 10
						mobcreation.strength_max = 10
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert

					if("Bio Warrior")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						mobcreation = new /mob/PC()
						mobcreation.race = "Bio Warrior"
						mobcreation.icon = 'Normal.dmi'
						mobcreation.karma = "Good"
						mobcreation.powerlevel = 175
						mobcreation.powerlevel_max = 175
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert

					if("Cooler")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						mobcreation = new /mob/PC()
						mobcreation.race = "Cooler"
						mobcreation.icon = 'Cooler form.dmi'
						mobcreation.karma = "Evil"
						mobcreation.powerlevel = 275
						mobcreation.powerlevel_max = 275
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert


					if("Dragon")
						if(prob(1))
							alert("Your dragon powers are so great that you are like a Shenron.")
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							mobcreation = new /mob/PC()
							mobcreation.race = "Dragon"
							mobcreation.icon = 'Normal.dmi'
							mobcreation.karma = "Evil"
							mobcreation.karma_rating = 95
							mobcreation.powerlevel = 100000000
							mobcreation.powerlevel_max = 100000000
							mobcreation.strength = 100000000
							mobcreation.strength_max = 100000000
							mobcreation.ki = 100000000
							mobcreation.ki_max = 100000000
							mobcreation.defence = 100000000
							mobcreation.defence_max = 100000000
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.contents += new/obj/Transform/Revert
						else
							alert("You were brought into this world prematurely.")
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							mobcreation = new /mob/PC()
							mobcreation.race = "Dragon"
							mobcreation.icon = 'Normal.dmi'
							mobcreation.karma = "Evil"
							mobcreation.karma_rating = 25
							mobcreation.powerlevel = 2000
							mobcreation.powerlevel_max = 2000
							mobcreation.strength = 2000
							mobcreation.strength_max = 2000
							mobcreation.ki = 2000
							mobcreation.ki_max = 2000
							mobcreation.defence = 2000
							mobcreation.defence_max = 2000
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.contents += new/obj/Transform/Revert

					if("Cyborg")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						mobcreation = new /mob/PC()
						mobcreation.race = "Cyborg"
						mobcreation.icon = 'cyborg.dmi'
						mobcreation.karma = "Evil"
						mobcreation.powerlevel = 1975
						mobcreation.powerlevel_max = 1275
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert

					if("Death Angel")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						mobcreation = new /mob/PC()
						mobcreation.race = "Death Angel"
						mobcreation.icon = 'Death Angel Trans 1.dmi'
						mobcreation.karma = "Evil"
						mobcreation.powerlevel = 2975
						mobcreation.powerlevel_max = 2275
						mobcreation.strength = 2000
						mobcreation.strength_max = 2000
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert
						mobcreation.verbs += new/mob/learn/verb/Self_Destruct

					if("Hatchhyack")
						if(prob(1))
							alert("You Camed from Future with a great power.")
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							mobcreation = new /mob/PC()
							mobcreation.race = "Hatchhyack"
							mobcreation.icon = 'Hatchhyack1.dmi'
							mobcreation.karma = "Evil"
							mobcreation.karma_rating = 25
							mobcreation.powerlevel = 100000000
							mobcreation.powerlevel_max = 100000000
							mobcreation.strength = 100000000
							mobcreation.strength_max = 100000000
							mobcreation.ki = 100000000
							mobcreation.ki_max = 100000000
							mobcreation.defence = 100000000
							mobcreation.defence_max = 100000000
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.contents += new/obj/Transform/Revert
						else
							alert("You camed from past with a little power.")
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							mobcreation = new /mob/PC()
							mobcreation.race = "Hatchhyack"
							mobcreation.icon = 'Hatchhyack1.dmi'
							mobcreation.karma = "Evil"
							mobcreation.powerlevel = 1500
							mobcreation.powerlevel_max = 2000
							mobcreation.strength = 1500
							mobcreation.strength_max = 1500
							mobcreation.ki = 1500
							mobcreation.ki_max = 1500
							mobcreation.defence = 1500
							mobcreation.defence_max = 1500
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.contents += new/obj/Transform/Revert

					if("Hybrid")
						if(prob(1))
							alert("You Camed from Space with a incredible power.")
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							mobcreation = new /mob/PC()
							mobcreation.race = "Hybrid"
							mobcreation.icon = 'Male android.dmi'
							mobcreation.karma = "Good"
							mobcreation.karma_rating = 65
							mobcreation.powerlevel = 100000000
							mobcreation.powerlevel_max = 100000000
							mobcreation.strength = 100000000
							mobcreation.strength_max = 100000000
							mobcreation.ki = 100000000
							mobcreation.ki_max = 100000000
							mobcreation.defence = 100000000
							mobcreation.defence_max = 100000000
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.contents += new/obj/Transform/Revert
							mobcreation.verbs += new/mob/learn/verb/Distructo_Disk
						else
							alert("You just started to train and your not so powerfull.")
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							mobcreation = new /mob/PC()
							mobcreation.race = "Hybrid"
							mobcreation.icon = 'Male android.dmi'
							mobcreation.karma = "Good"
							mobcreation.powerlevel = 2500
							mobcreation.powerlevel_max = 2500
							mobcreation.strength = 2500
							mobcreation.strength_max = 2500
							mobcreation.ki = 2500
							mobcreation.ki_max = 2500
							mobcreation.defence = 2500
							mobcreation.defence_max = 2500
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.contents += new/obj/Transform/Revert
							mobcreation.verbs += new/mob/learn/verb/Distructo_Disk
					if("Makenshi")
						mobcreation = new /mob/PC()
						if(prob(33))
							switch(alert("Do you wish to be born as a Dark Makenshi?","Race","Yes","No"))
								if("Yes")
									alert("The evil part of your origional self has now appeared... Bring onto the world your unstoppable POWER!")
									alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
									mobcreation.race = "Dark Makenshi"
									mobcreation.icon = 'Makenshi Normal Form.dmi'
									mobcreation.powerlevel = 100000000
									mobcreation.powerlevel_max = 100000000
									mobcreation.strength = 100000000
									mobcreation.strength_max = 100000000
									mobcreation.ki = 100000000
									mobcreation.ki_max = 100000000
									mobcreation.defence = 100000000
									mobcreation.defence_max = 100000000
									mobcreation.contents += new/obj/Transform/Transform
									mobcreation.Karma()
								if("No")
									alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
									alert("You are Born as a Good Makenshi, an Ancient Wise and Powerfull race, you will become a force to be reckoned with!")
									mobcreation.race = "Makenshi"
									mobcreation.icon = 'Makenshi Normal Form.dmi'
									mobcreation.powerlevel = 20000
									mobcreation.powerlevel_max = 20000
									mobcreation.strength = 20000
									mobcreation.strength_max = 20000
									mobcreation.ki = 20000
									mobcreation.ki_max = 20000
									mobcreation.defence = 20000
									mobcreation.defence_max = 20000
									mobcreation.contents += new/obj/Transform/Transform
									mobcreation.Karma()
						else
							alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
							alert("You are Born as a Good Makenshi, an Ancient Wise and Powerfull race, you will become a force to be reckoned with!")
							mobcreation.race = "Makenshi"
							mobcreation.icon = 'Makenshi Normal Form.dmi'
							mobcreation.powerlevel = 20000
							mobcreation.powerlevel_max = 20000
							mobcreation.strength = 20000
							mobcreation.strength_max = 20000
							mobcreation.ki = 20000
							mobcreation.ki_max = 20000
							mobcreation.defence = 20000
							mobcreation.defence_max = 20000
							mobcreation.contents += new/obj/Transform/Transform
							mobcreation.Karma()

					if("Mystic Roisu")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						alert("You are born unlike any Human ever of all existance. You have become Mystic Roisu type Human which is the strongest being of all existance in Dragon ball Kai Worlds Mightiest! Enjoy...")
						mobcreation = new /mob/PC()
						mobcreation.race = "Mystic Roisu"
						mobcreation.karma = "Evil"
						mobcreation.powerlevel = 250
						mobcreation.powerlevel_max = 250
						mobcreation.verbs += new/mob/learn/verb/Ki_Absorb
						mobcreation.verbs += new/mob/learn/verb/Scan
						mobcreation.verbs += new/mob/learn/verb/Self_Destruct
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.learn_absorb = 1
						mobcreation.learn_scan = 1
						mobcreation.learn_selfdestruct = 1
						mobcreation.Skin()

					if("Female Kai")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						mobcreation = new /mob/PC()
						mobcreation.race = "Female Kai"
						mobcreation.icon = 'female-kai form 1.dmi'
						mobcreation.karma = "Good"
						mobcreation.karma_rating = 100
						mobcreation.powerlevel = 250
						mobcreation.powerlevel_max = 250
						mobcreation.strength = 10
						mobcreation.strength_max = 10
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.contents += new/obj/Transform/Revert


					if("KooG KinG")
						alert("By Clicking 'OK' you agree to the rules of the game, which include: No Bug Abusing, No Foul Language, Treat Everyone how you wish to be treated, No Spamming of any kind, and you will treat everyone with respect and have fun! Failure to follow by this WILL result in PUNISHMENT! Which could Include: Mute/Boot/Ban or your I.P Plus a complaint sent to your Internet Provider about Spamming which is illegal, if you encounter a black screen/glitches, please wait while resources are downloaded from the FTP server.")
						alert("You Are Born As An Awesome race with incredible power. The Pixel Artist of this race is Will849(Koog) thank him for creating It Enjoy!!")
						mobcreation = new /mob/PC()
						mobcreation.race = "KinG KooG"
						mobcreation.icon = 'Bubbless.dmi'
						mobcreation.karma = "Good"
						mobcreation.powerlevel = 250
						mobcreation.powerlevel_max = 250
						mobcreation.verbs += new/mob/learn/verb/Ki_Absorb
						mobcreation.verbs += new/mob/learn/verb/Scan
						mobcreation.verbs += new/mob/learn/verb/Self_Destruct
						mobcreation.contents += new/obj/Transform/Transform
						mobcreation.learn_absorb = 1
						mobcreation.learn_scan = 1
						mobcreation.learn_selfdestruct = 1

				if(client.IsByondMember())
					mobcreation.level = 500
					mobcreation.powerlevel = 500000
					mobcreation.powerlevel_max = 500000
					mobcreation.ki = 50000000
					mobcreation.ki_max = 500000
					mobcreation.strength = 500000
					mobcreation.strength_max = 500000
					mobcreation.defence = 500000
					mobcreation.defence_max = 500000
					mobcreation.zenni = 500000000
					mobcreation.tnl = 20000
					mobcreation.mode = 3


				mobcreation.energy_code = rand(0000001,9999999)
				mobcreation.it_blocked = 1
				mobcreation.loc = locate(144,75,1)
				mobcreation.name = newname

				if(src.save_file_1)
					mobcreation.save_file_1 = 1
				if(src.save_file_2)
					mobcreation.save_file_2 = 1
				if(src.save_file_3)
					mobcreation.save_file_3 = 1

				var/savefile/N = new("World Save Files/Player Names.sav")
				Name.Add(ckey(mobcreation.name))
				N["Name"] << Name

				world << "<font color = #F9DB13>World News: <font color = white>Everyone welcome our newest Player: [mobcreation.name] the [mobcreation.race]!"
				src.client.mob = mobcreation
				del(src)
