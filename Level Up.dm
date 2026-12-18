mob/var/level_tp = 0
mob/var/level_chance = 0

mob/proc/Level_Up()

	var/powerlevel_bonus = 0
	var/ki_bonus = 0
	var/st_bonus = 0
	var/de_bonus = 0
	if(src.exp >= src.tnl)
		switch(src.mode)
			if(1)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat

					if("Half Saiyan")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(20,50)//average stat
						de_bonus = rand(40,100)//high stat 2

					if("Changling")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(60,200)//high stat 2
						st_bonus = rand(20,50)//average stat
						de_bonus = rand(10,30)//low stat
					if("Human")
						powerlevel_bonus = rand(35,130)//average stat
						ki_bonus = rand(40,200)//low stat
						st_bonus = rand(40,100)//high stat 1
						de_bonus = rand(40,100)//high stat 2
					if("Tuffle")
						powerlevel_bonus = rand(35,130)//average stat
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 1
						de_bonus = rand(40,100)//high stat 2
					if("Demon")
						powerlevel_bonus = rand(35,130)//average stat
						ki_bonus = rand(60,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(10,30)//low stat
					if("Bio-Android")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Majin")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(35,130)//average stat
						st_bonus = rand(10,30)//low stat
						de_bonus = rand(40,100)//high stat 2
					if("Namek")
						powerlevel_bonus = rand(35,130)//average stat
						ki_bonus = rand(60,200)//high stat 1
						st_bonus = rand(10,30)//low stat
						de_bonus = rand(40,100)//high stat 2
					if("Android")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Unknown")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Angel")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Bojack")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Legendary Saiyan")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Kai")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Bio Warrior")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Namek")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Saibaman")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Cooler")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,150)//low stat 1
						ki_bonus = rand(30,300)//high stat
						st_bonus = rand(40,200)//average stat 2
						de_bonus = rand(20,250)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(20,150)//high stat 1
						ki_bonus = rand(30,300)//low stat
						st_bonus = rand(50,200)//average stat 2
						de_bonus = rand(20,250)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(20,150)//high stat 1
						ki_bonus = rand(30,300)//low stat
						st_bonus = rand(50,200)//average stat 2
						de_bonus = rand(20,250)//average stat
					if("Hatchhyack")
						powerlevel_bonus = rand(20,150)//high stat 1
						ki_bonus = rand(30,300)//low stat
						st_bonus = rand(50,200)//average stat 2
						de_bonus = rand(20,250)//average stat
					if("Hybrid")
						powerlevel_bonus = rand(20,150)//high stat 1
						ki_bonus = rand(30,300)//low stat
						st_bonus = rand(50,200)//average stat 2
						de_bonus = rand(20,250)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(20,150)//high stat 1
						ki_bonus = rand(30,300)//low stat
						st_bonus = rand(50,200)//average stat 2
						de_bonus = rand(20,250)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(20,150)//high stat 1
						ki_bonus = rand(30,300)//low stat
						st_bonus = rand(50,200)//average stat 2
						de_bonus = rand(20,250)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Female Kai")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("KinG KooG")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
			if(2)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(100,400)
						ki_bonus = rand(25,140)
						st_bonus = rand(85,200)
						de_bonus = rand(40,130)
					if("Half Saiyan")
						powerlevel_bonus = rand(100,400)
						ki_bonus = rand(25,140)
						st_bonus = rand(40,130)
						de_bonus = rand(85,200)
					if("Changling")
						powerlevel_bonus = rand(100,400)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(40,130)
					if("Human")
						powerlevel_bonus = rand(65,200)
						ki_bonus = rand(25,140)
						st_bonus = rand(85,200)
						de_bonus = rand(85,200)
					if("Tuffle")
						powerlevel_bonus = rand(65,200)
						ki_bonus = rand(25,140)
						st_bonus = rand(85,200)
						de_bonus = rand(85,200)
					if("Demon")
						powerlevel_bonus = rand(65,200)
						ki_bonus = rand(100,400)
						st_bonus = rand(85,200)
						de_bonus = rand(40,130)
					if("Bio-Android")
						powerlevel_bonus = rand(100,400)
						ki_bonus = rand(25,140)
						st_bonus = rand(85,200)
						de_bonus = rand(40,130)
					if("Majin")
						powerlevel_bonus = rand(100,400)
						ki_bonus = rand(65,200)
						st_bonus = rand(25,85)
						de_bonus = rand(85,200)
					if("Namek")
						powerlevel_bonus = rand(65,200)
						ki_bonus = rand(100,400)
						st_bonus = rand(25,85)
						de_bonus = rand(85,200)
					if("Android")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("Unknown")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("Dark Angel")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("Bojack")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("Legendary Saiyan")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("Kai")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("Bio Warrior")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Namek")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Saibaman")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Cooler")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,500)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,250)//low stat 1
						ki_bonus = rand(30,400)//high stat
						st_bonus = rand(40,300)//average stat 2
						de_bonus = rand(20,350)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(20,250)//high stat 1
						ki_bonus = rand(30,350)//low stat
						st_bonus = rand(50,250)//average stat 2
						de_bonus = rand(20,290)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(60,250)//low stat 1
						ki_bonus = rand(30,400)//high stat
						st_bonus = rand(40,300)//average stat 2
						de_bonus = rand(20,350)//high stat
					if("Hatchhyack")
						powerlevel_bonus = rand(60,250)//low stat 1
						ki_bonus = rand(30,400)//high stat
						st_bonus = rand(40,300)//average stat 2
						de_bonus = rand(20,350)//high stat
					if("Hybrid")
						powerlevel_bonus = rand(20,230)//high stat 1
						ki_bonus = rand(30,300)//low stat
						st_bonus = rand(50,400)//average stat 2
						de_bonus = rand(20,450)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(20,850)//high stat 1
						ki_bonus = rand(30,600)//low stat
						st_bonus = rand(50,700)//average stat 2
						de_bonus = rand(20,850)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(20,750)//high stat 1
						ki_bonus = rand(30,800)//low stat
						st_bonus = rand(50,600)//average stat 2
						de_bonus = rand(20,550)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("Female Kai")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("KooG KinG")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
			if(3)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(300,700)
						ki_bonus = rand(100,250)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Half Saiyan")
						powerlevel_bonus = rand(300,700)
						ki_bonus = rand(100,250)
						st_bonus = rand(150,400)
						de_bonus = rand(200,600)
					if("Changling")
						powerlevel_bonus = rand(300,700)
						ki_bonus = rand(300,700)
						st_bonus = rand(150,400)
						de_bonus = rand(100,250)
					if("Human")
						powerlevel_bonus = rand(200,600)
						ki_bonus = rand(100,250)
						st_bonus = rand(200,600)
						de_bonus = rand(200,600)
					if("Tuffle")
						powerlevel_bonus = rand(200,600)
						ki_bonus = rand(100,250)
						st_bonus = rand(200,600)
						de_bonus = rand(200,600)
					if("Demon")
						powerlevel_bonus = rand(200,600)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(100,250)
					if("Bio-Android")
						powerlevel_bonus = rand(300,700)
						ki_bonus = rand(100,250)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Majin")
						powerlevel_bonus = rand(300,700)
						ki_bonus = rand(200,600)
						st_bonus = rand(100,250)
						de_bonus = rand(200,600)
					if("Namek")
						powerlevel_bonus = rand(200,600)
						ki_bonus = rand(300,700)
						st_bonus = rand(100,250)
						de_bonus = rand(200,600)
					if("Android")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Unknown")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Dark Angel")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Bojack")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Legendary Saiyan")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Kai")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Bio Warrior")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Namek")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Saibaman")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Cooler")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,200)//low stat
						st_bonus = rand(40,200)//high stat 2
						de_bonus = rand(20,500)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,550)//low stat 1
						ki_bonus = rand(30,500)//high stat
						st_bonus = rand(40,500)//average stat 2
						de_bonus = rand(20,550)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(20,750)//high stat 1
						ki_bonus = rand(30,450)//low stat
						st_bonus = rand(50,250)//average stat 2
						de_bonus = rand(20,690)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,200)//low stat
						st_bonus = rand(40,200)//high stat 2
						de_bonus = rand(20,500)//average stat
					if("Hatchhyack")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,200)//low stat
						st_bonus = rand(40,200)//high stat 2
						de_bonus = rand(20,500)//average stat
					if("Hybrid")
						powerlevel_bonus = rand(20,730)//high stat 1
						ki_bonus = rand(30,500)//low stat
						st_bonus = rand(50,600)//average stat 2
						de_bonus = rand(20,750)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(30,850)//high stat 1
						ki_bonus = rand(30,600)//low stat
						st_bonus = rand(50,700)//average stat 2
						de_bonus = rand(40,850)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(50,750)//high stat 1
						ki_bonus = rand(30,800)//low stat
						st_bonus = rand(50,600)//average stat 2
						de_bonus = rand(40,550)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Female Kai")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("KooG KinG")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
			if(4)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(700,1200)
						ki_bonus = rand(300,600)
						st_bonus = rand(600,1000)
						de_bonus = rand(400,750)
					if("Half Saiyan")
						powerlevel_bonus = rand(700,1200)
						ki_bonus = rand(300,600)
						st_bonus = rand(400,750)
						de_bonus = rand(600,1000)
					if("Changling")
						powerlevel_bonus = rand(700,1200)
						ki_bonus = rand(700,1200)
						st_bonus = rand(400,750)
						de_bonus = rand(200,450)
					if("Human")
						powerlevel_bonus = rand(600,1000)
						ki_bonus = rand(300,600)
						st_bonus = rand(600,1000)
						de_bonus = rand(600,1000)
					if("Tuffle")
						powerlevel_bonus = rand(600,1000)
						ki_bonus = rand(300,600)
						st_bonus = rand(600,1000)
						de_bonus = rand(600,1000)
					if("Demon")
						powerlevel_bonus = rand(600,1000)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Bio-Android")
						powerlevel_bonus = rand(700,1200)
						ki_bonus = rand(300,600)
						st_bonus = rand(600,1000)
						de_bonus = rand(400,750)
					if("Majin")
						powerlevel_bonus = rand(700,1200)
						ki_bonus = rand(600,1000)
						st_bonus = rand(200,450)
						de_bonus = rand(600,1000)
					if("Namek")
						powerlevel_bonus = rand(600,1000)
						ki_bonus = rand(700,1200)
						st_bonus = rand(200,450)
						de_bonus = rand(600,1000)
					if("Android")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Unknown")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Dark Angel")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Bojack")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Legendary Saiyan")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Kai")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Bio Warrior")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Namek")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Saibaman")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Cooler")
						powerlevel_bonus = rand(90,200)//high stat 1
						ki_bonus = rand(50,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(50,500)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,550)//low stat 1
						ki_bonus = rand(30,500)//high stat
						st_bonus = rand(40,500)//average stat 2
						de_bonus = rand(20,550)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(50,750)//high stat 1
						ki_bonus = rand(60,450)//low stat
						st_bonus = rand(70,250)//average stat 2
						de_bonus = rand(50,690)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(50,750)//high stat 1
						ki_bonus = rand(60,450)//low stat
						st_bonus = rand(70,250)//average stat 2
						de_bonus = rand(50,690)//average stat
					if("Hatchhyack")
						powerlevel_bonus = rand(50,750)//high stat 1
						ki_bonus = rand(60,450)//low stat
						st_bonus = rand(70,250)//average stat 2
						de_bonus = rand(50,690)//average stat
					if("Hybrid")
						powerlevel_bonus = rand(20,730)//high stat 1
						ki_bonus = rand(30,700)//low stat
						st_bonus = rand(50,700)//average stat 2
						de_bonus = rand(20,750)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(30,850)//high stat 1
						ki_bonus = rand(30,600)//low stat
						st_bonus = rand(50,700)//average stat 2
						de_bonus = rand(40,850)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(50,750)//high stat 1
						ki_bonus = rand(30,800)//low stat
						st_bonus = rand(50,600)//average stat 2
						de_bonus = rand(40,550)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Female Kai")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("KooG KinG")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
			if(5)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(1400,3000)
						ki_bonus = rand(700,1300)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Half Saiyan")
						powerlevel_bonus = rand(1400,3000)
						ki_bonus = rand(700,1300)
						st_bonus = rand(700,1200)
						de_bonus = rand(1000,1700)
					if("Changling")
						powerlevel_bonus = rand(1400,3000)
						ki_bonus = rand(1400,3000)
						st_bonus = rand(700,1200)
						de_bonus = rand(450,900)
					if("Human")
						powerlevel_bonus = rand(1000,2500)
						ki_bonus = rand(700,1300)
						st_bonus = rand(1000,1700)
						de_bonus = rand(1000,1700)
					if("Tuffle")
						powerlevel_bonus = rand(1000,2500)
						ki_bonus = rand(700,1300)
						st_bonus = rand(1000,1700)
						de_bonus = rand(1000,1700)
					if("Demon")
						powerlevel_bonus = rand(1000,2500)
						ki_bonus = rand(1400,3000)
						st_bonus = rand(1000,1700)
						de_bonus = rand(450,900)
					if("Bio-Android")
						powerlevel_bonus = rand(1400,3000)
						ki_bonus = rand(700,1300)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Majin")
						powerlevel_bonus = rand(1400,3000)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(450,900)
						de_bonus = rand(1000,1700)
					if("Namek")
						powerlevel_bonus = rand(1000,2500)
						ki_bonus = rand(1400,3000)
						st_bonus = rand(450,900)
						de_bonus = rand(1000,1700)
					if("Android")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Unknown")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Dark Angel")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Bojack")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Legendary Saiyan")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Kai")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Bio Warrior")
						powerlevel_bonus = rand(1000,2000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Namek")
						powerlevel_bonus = rand(1000,2000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Saibaman")
						powerlevel_bonus = rand(1000,2000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Cooler")
						powerlevel_bonus = rand(90,200)//high stat 1
						ki_bonus = rand(50,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(50,500)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,950)//low stat 1
						ki_bonus = rand(30,1000)//high stat
						st_bonus = rand(40,1200)//average stat 2
						de_bonus = rand(20,1550)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(50,2750)//high stat 1
						ki_bonus = rand(60,1450)//low stat
						st_bonus = rand(70,1250)//average stat 2
						de_bonus = rand(50,1690)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Hatchhyack")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Hybrid")
						powerlevel_bonus = rand(420,1730)//high stat 1
						ki_bonus = rand(330,1700)//low stat
						st_bonus = rand(250,1700)//average stat 2
						de_bonus = rand(120,1750)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(430,1850)//high stat 1
						ki_bonus = rand(530,1600)//low stat
						st_bonus = rand(450,1700)//average stat 2
						de_bonus = rand(140,1850)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(350,750)//high stat 1
						ki_bonus = rand(330,1800)//low stat
						st_bonus = rand(350,1600)//average stat 2
						de_bonus = rand(340,1550)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Female Kai")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("KooG KinG")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
			if(6)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(3000,5000)
						ki_bonus = rand(1500,3400)
						st_bonus = rand(1750,3000)
						de_bonus = rand(1500,2250)
					if("Half Saiyan")
						powerlevel_bonus = rand(3000,5000)
						ki_bonus = rand(1500,3400)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Changling")
						powerlevel_bonus = rand(3000,5000)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(900,1400)
					if("Human")
						powerlevel_bonus = rand(2200,4200)
						ki_bonus = rand(1500,3400)
						st_bonus = rand(1750,3000)
						de_bonus = rand(1750,3000)
					if("Tuffle")
						powerlevel_bonus = rand(2200,4200)
						ki_bonus = rand(1500,3400)
						st_bonus = rand(1750,3000)
						de_bonus = rand(1750,3000)
					if("Demon")
						powerlevel_bonus = rand(2200,4200)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1750,3000)
						de_bonus = rand(900,1400)
					if("Bio-Android")
						powerlevel_bonus = rand(3000,5000)
						ki_bonus = rand(1500,3400)
						st_bonus = rand(1750,3000)
						de_bonus = rand(1500,2250)
					if("Majin")
						powerlevel_bonus = rand(3000,5000)
						ki_bonus = rand(2200,4200)
						st_bonus = rand(900,1400)
						de_bonus = rand(1750,3000)
					if("Namek")
						powerlevel_bonus = rand(2200,4200)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(900,1400)
						de_bonus = rand(1750,3000)
					if("Android")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Unknown")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Dark Angel")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Bojack")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Legendary Saiyan")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Kai")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Bio Warrior")
						powerlevel_bonus = rand(2000,4000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Namek")
						powerlevel_bonus = rand(2000,4000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Saibaman")
						powerlevel_bonus = rand(2000,4000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Cooler")
						powerlevel_bonus = rand(1900,4200)//high stat 1
						ki_bonus = rand(2050,3100)//low stat
						st_bonus = rand(2040,3100)//high stat 2
						de_bonus = rand(2050,3500)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,3950)//low stat 1
						ki_bonus = rand(30,5000)//high stat
						st_bonus = rand(40,3200)//average stat 2
						de_bonus = rand(20,5550)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(1950,2750)//high stat 1
						ki_bonus = rand(560,1450)//low stat
						st_bonus = rand(570,1250)//average stat 2
						de_bonus = rand(550,1690)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Hatchhyack")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Hybrid")
						powerlevel_bonus = rand(2420,4730)//high stat 1
						ki_bonus = rand(3330,4700)//low stat
						st_bonus = rand(3250,3700)//average stat 2
						de_bonus = rand(3120,5750)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(430,4850)//high stat 1
						ki_bonus = rand(3530,4600)//low stat
						st_bonus = rand(3450,4700)//average stat 2
						de_bonus = rand(3140,4850)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(4650,5750)//high stat 1
						ki_bonus = rand(3330,3800)//low stat
						st_bonus = rand(3350,4600)//average stat 2
						de_bonus = rand(3340,5440)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Female Kai")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("KooG KinG")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
			if(7)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(9000,13000)
						ki_bonus = rand(4500,6500)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Half Saiyan")
						powerlevel_bonus = rand(9000,13000)
						ki_bonus = rand(4500,6500)
						st_bonus = rand(2500,4000)
						de_bonus = rand(3000,5000)
					if("Changling")
						powerlevel_bonus = rand(9000,13000)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(2500,4000)
						de_bonus = rand(1500,2500)
					if("Human")
						powerlevel_bonus = rand(7000,9000)
						ki_bonus = rand(4500,6500)
						st_bonus = rand(3000,5000)
						de_bonus = rand(3000,5000)
					if("Tuffle")
						powerlevel_bonus = rand(7000,9000)
						ki_bonus = rand(4500,6500)
						st_bonus = rand(3000,5000)
						de_bonus = rand(3000,5000)
					if("Demon")
						powerlevel_bonus = rand(7000,9000)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(1500,2500)
					if("Bio-Android")
						powerlevel_bonus = rand(9000,13000)
						ki_bonus = rand(4500,6500)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Majin")
						powerlevel_bonus = rand(9000,13000)
						ki_bonus = rand(7000,9000)
						st_bonus = rand(1500,2500)
						de_bonus = rand(3000,5000)
					if("Namek")
						powerlevel_bonus = rand(7000,9000)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(1500,2500)
						de_bonus = rand(3000,5000)
					if("Android")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Unknown")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Dark Angel")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Bojack")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Legendary Saiyan")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Kai")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Bio Warrior")
						powerlevel_bonus = rand(6000,9000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Namek")
						powerlevel_bonus = rand(6000,9000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Saibaman")
						powerlevel_bonus = rand(6000,9000)//high stat 1
						ki_bonus = rand(200,800)//low stat
						st_bonus = rand(400,700)//high stat 2
						de_bonus = rand(200,500)//average stat
					if("Cooler")
						powerlevel_bonus = rand(5900,9200)//high stat 1
						ki_bonus = rand(2050,3100)//low stat
						st_bonus = rand(2040,3100)//high stat 2
						de_bonus = rand(2050,3500)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,7950)//low stat 1
						ki_bonus = rand(30,9000)//high stat
						st_bonus = rand(40,3200)//average stat 2
						de_bonus = rand(20,6550)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(6950,10750)//high stat 1
						ki_bonus = rand(6560,11450)//low stat
						st_bonus = rand(5570,11250)//average stat 2
						de_bonus = rand(4550,11690)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(9000,13000)
						ki_bonus = rand(4500,6500)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Hatchhyack")
						powerlevel_bonus = rand(9000,13000)
						ki_bonus = rand(4500,6500)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Hybrid")
						powerlevel_bonus = rand(7420,14730)//high stat 1
						ki_bonus = rand(13330,14700)//low stat
						st_bonus = rand(13250,13700)//average stat 2
						de_bonus = rand(13120,15750)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(9430,9850)//high stat 1
						ki_bonus = rand(3530,9600)//low stat
						st_bonus = rand(3450,11700)//average stat 2
						de_bonus = rand(3140,14850)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(14650,15750)//high stat 1
						ki_bonus = rand(6330,13800)//low stat
						st_bonus = rand(6350,9600)//average stat 2
						de_bonus = rand(7340,9440)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Female Kai")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("KooG KinG")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
			if(8)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(18000,50000)
						ki_bonus = rand(10000,25000)
						st_bonus = rand(1800,2800)
						de_bonus = rand(1000,2200)
					if("Half Saiyan")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Changling")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Human")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Tuffle")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Demon")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Bio-Android")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Majin")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Namek")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Android")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Unknown")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Dark Angel")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Bojack")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Legendary Saiyan")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Kai")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Bio Warrior")
						powerlevel_bonus = rand(25000,30000)
						ki_bonus = rand(25000,30000)
						st_bonus = rand(900,1500)
						de_bonus = rand(900,1500)
					if("Dark Namek")
						powerlevel_bonus = rand(25000,30000)
						ki_bonus = rand(25000,30000)
						st_bonus = rand(900,1500)
						de_bonus = rand(900,1500)
					if("Saibaman")
						powerlevel_bonus = rand(25000,30000)
						ki_bonus = rand(25000,30000)
						st_bonus = rand(900,1500)
						de_bonus = rand(900,1500)
					if("Cooler")
						powerlevel_bonus = rand(21900,44200)//high stat 1
						ki_bonus = rand(2050,3100)//low stat
						st_bonus = rand(22040,43100)//high stat 2
						de_bonus = rand(2050,3500)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,37950)//low stat 1
						ki_bonus = rand(30,40000)//high stat
						st_bonus = rand(40,8200)//average stat 2
						de_bonus = rand(20,40550)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(26950,40750)//high stat 1
						ki_bonus = rand(36560,41450)//low stat
						st_bonus = rand(25570,31250)//average stat 2
						de_bonus = rand(24550,31690)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Hatchhyack")
						powerlevel_bonus = rand(25000,30000)
						ki_bonus = rand(25000,30000)
						st_bonus = rand(900,1500)
						de_bonus = rand(900,1500)
					if("Hybrid")
						powerlevel_bonus = rand(14420,34730)//high stat 1
						ki_bonus = rand(13330,34700)//low stat
						st_bonus = rand(33250,43700)//average stat 2
						de_bonus = rand(23120,45750)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(29430,39850)//high stat 1
						ki_bonus = rand(13530,29600)//low stat
						st_bonus = rand(13450,31700)//average stat 2
						de_bonus = rand(23140,34850)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(44650,55750)//high stat 1
						ki_bonus = rand(26330,13800)//low stat
						st_bonus = rand(16350,19600)//average stat 2
						de_bonus = rand(37340,19440)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Female Kai")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("KooG KinG")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)

		src.exp -= src.tnl
		src.level ++
		src.level_tp ++
		src.level_chance ++

		src << "<center><I>------------------------------</I></center>"
		src << "<center><font color = #FBEC5D>« Level Up: \white [src] <font color = #FBEC5D> Level: \white [src.level] <font color = #FBEC5D>»</font></center>"

		if(powerlevel_bonus >=1)
			src << "<center><I>Your stored energy explodes as your power level grows \white +[powerlevel_bonus]</center>"

		if(ki_bonus >=1)
			src << "<center><I>Your stored energy explodes as your ki grows \white +[ki_bonus]</center>"

		if(st_bonus >= 1)
			src << "<center><I>Your stored energy explodes as your strength grows \white +[st_bonus]</center>"

		if(de_bonus >= 1)
			src << "<center><I>Your stored energy explodes as your defense grows \white +[de_bonus]</center>"

		if(src.level_tp >= 5)
			src << "<center><I><font color = yellow>--::{<font color = green> Training Points<font color = red> +58474 <font color = yellow>}::--</center>"
			src.tp += 58474
			src.level_tp = 0

		if(src.kk_quest2_start && !src.kk_quest2_complete)
			src.Kai_levels += 1

		if(src.level_chance >= 2)
			var/chance = rand(1,5)
			var/chance_up = rand(1,2)

			if(chance == 1)
				if(src.block_max < 66)
					src << "<center><I>Chance to Block \white +[chance_up]%</center>"
					src.block += chance_up
					src.block_max += chance_up
					src.level_chance = 0
			if(chance == 2)
				if(src.reflect_max < 66)
					src << "<center><I>Chance to Reflect \white +[chance_up]%</center>"
					src.reflect += chance_up
					src.reflect_max += chance_up
					src.level_chance = 0
			if(chance == 3)
				if(src.dodge_max < 66)
					src << "<center><I>Chance to Dodge \white +[chance_up]%</center>"
					src.dodge += chance_up
					src.dodge_max += chance_up
					src.level_chance = 0
			if(chance == 4)
				if(src.critical_max < 66)
					src << "<center><I>Chance to Critical \white +[chance_up]%</center>"
					src.critical += chance_up
					src.critical_max += chance_up
					src.level_chance = 0
			if(chance == 5)
				if(src.counter_max < 66)
					src << "<center><I>Chance to Counter \white +[chance_up]%</center>"
					src.counter += chance_up
					src.counter_max += chance_up
					src.level_chance = 0
		src << "<center><I>------------------------------</I></center>"


		src.powerlevel_max += powerlevel_bonus
		src.ki_max += ki_bonus
		src.unarmed_max += 5
		src.ki_skill_max  += 5

		src.strength += st_bonus
		src.defence += de_bonus
		src.strength_max += st_bonus
		src.defence_max += de_bonus
		src.Mode()


		if(src.train_chromosome)
			spawn(5) src.Train_SSJ()

		spawn(5) src.Skill_Gain()
		spawn(5) src.Level_Up()

mob
	proc
		Train_SSJ()
			if(!src.gone_ssj && src.level >= 50)
				if(src.race == "Half Saiyan")
					if(src.powerlevel_max >= 75000)
						src.gone_ssj = 1
						src.icon_state = "enrage"

						Quake_Effect(src,duration=30,strength=1)

						view(6) << "\white <I>[src.name] feels an uncontrollable rage burning in them as they remember those Saiyan's who have Surpassed them"
						sleep(25)
						view(6) << "\white <I>[src.name] clentchs their fists, as tears well in their eyes. Veins protrude from their hands and forehead as the ground rumbles"
						sleep(25)
						view(6) << "\white [src.name]: I AM THE STRONGEST OF THE SAIYAN'S! NO ONE SHALL SURPASS ME!!"


						src.contents += new/obj/Transform/Transform
						src.contents += new/obj/Transform/Revert

						src.Half_Saiyan_Trans()
						Explode(new /Effect/BasicBoom(src.loc,1,3))

						sleep(50)
						src.icon_state = ""

						var/chance = rand(30,60)

						if(prob(chance))
							src << "You are unable to fully control your Super Saiyan state!"
							src.Half_Saiyan_Revert()
				else
					if(src.race == "Saiyan")
						if(src.powerlevel_max >= 85000)
							src.gone_ssj = 1
							src.icon_state = "enrage"

							Quake_Effect(src,duration=30,strength=1)
							view(6) << "\white <I>The earth around [src.name] begins to shake from a surge of power! "
							view(6) << "\white <I>[src.name]' Rage begins to swell within him as [src.name] remembers all those who have surpassed him..."
							sleep(25)
							view(6) << "\white <I>[src.name] clentchs their fists, Tears escape from [src.name] eyes, veins begin to protrude, the earth shaking seems to get worst..."
							sleep(25)
							view(6) << "\white [src.name]: I AM THE STRONGEST SAIYAN!!! I WILL NEVER LOOSE!!!"


							src.contents += new/obj/Transform/Transform
							src.contents += new/obj/Transform/Revert

							src.Half_Saiyan_Trans()
							Explode(new /Effect/BasicBoom(src.loc,1,3))

							sleep(50)
							src.icon_state = ""

							var/chance = rand(30,60)

							if(prob(chance))
								src << "You are unable to fully control your Super Saiyan state!"
								src.Saiyan_Revert()

			else
				return


mob/proc
	Mode()
		if(src.level == 10)
			mode = 2
			tnl = 6000  //was 7500

		else if(src.level == 50) //was 75
			mode= 3
			tnl = 20000

		else if(src.level == 150) //was 200
			tnl = 50000
			mode = 4
		else if(src.level == 300) //was 350
			tnl = 100000
			mode= 5

		else if(src.level == 500)
			tnl = 200000

		else if(src.level == 750)
			tnl = 650000 //was 600000
			mode= 6

		else if(src.level == 1150)
			tnl = 650000 //was 1000000

		else if(src.level == 1850) //was 1750
			if(src.mode == 6)
				tnl = 650000 //was 2500000
				mode= 7

		else if(src.level == 7500)
			if(src.mode == 7)
				tnl = 650000
				mode = 8

mob/proc/Quiet_Level_Up()

	var/powerlevel_bonus = 0
	var/ki_bonus = 0
	var/st_bonus = 0
	var/de_bonus = 0
	if(src.exp >= src.tnl)
		switch(src.mode)
			if(1)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat

					if("Half Saiyan")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(20,50)//average stat
						de_bonus = rand(40,100)//high stat 2

					if("Changling")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(60,200)//high stat 2
						st_bonus = rand(20,50)//average stat
						de_bonus = rand(10,30)//low stat
					if("Human")
						powerlevel_bonus = rand(35,130)//average stat
						ki_bonus = rand(40,200)//low stat
						st_bonus = rand(40,100)//high stat 1
						de_bonus = rand(40,100)//high stat 2
					if("Tuffle")
						powerlevel_bonus = rand(35,130)//average stat
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 1
						de_bonus = rand(40,100)//high stat 2
					if("Demon")
						powerlevel_bonus = rand(35,130)//average stat
						ki_bonus = rand(60,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(10,30)//low stat
					if("Bio-Android")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Majin")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(35,130)//average stat
						st_bonus = rand(10,30)//low stat
						de_bonus = rand(40,100)//high stat 2
					if("Namek")
						powerlevel_bonus = rand(35,130)//average stat
						ki_bonus = rand(60,200)//high stat 1
						st_bonus = rand(10,30)//low stat
						de_bonus = rand(40,100)//high stat 2
					if("Android")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Unknown")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Angel")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Bojack")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Legendary Saiyan")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Kai")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Bio Warrior")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Namek")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Saibaman")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Cooler")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,150)//low stat 1
						ki_bonus = rand(30,300)//high stat
						st_bonus = rand(40,200)//average stat 2
						de_bonus = rand(20,250)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(20,150)//high stat 1
						ki_bonus = rand(30,300)//low stat
						st_bonus = rand(50,200)//average stat 2
						de_bonus = rand(20,250)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(20,150)//high stat 1
						ki_bonus = rand(30,300)//low stat
						st_bonus = rand(50,200)//average stat 2
						de_bonus = rand(20,250)//average stat
					if("Hatchhyack")
						powerlevel_bonus = rand(20,150)//high stat 1
						ki_bonus = rand(30,300)//low stat
						st_bonus = rand(50,200)//average stat 2
						de_bonus = rand(20,250)//average stat
					if("Hybrid")
						powerlevel_bonus = rand(20,150)//high stat 1
						ki_bonus = rand(30,300)//low stat
						st_bonus = rand(50,200)//average stat 2
						de_bonus = rand(20,250)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(20,150)//high stat 1
						ki_bonus = rand(30,300)//low stat
						st_bonus = rand(50,200)//average stat 2
						de_bonus = rand(20,250)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(20,150)//high stat 1
						ki_bonus = rand(30,300)//low stat
						st_bonus = rand(50,200)//average stat 2
						de_bonus = rand(20,250)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Female Kai")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("KooG KinG")
						powerlevel_bonus = rand(10,100)//low stat
						ki_bonus = rand(40,200)//high stat 1
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
			if(2)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(100,400)
						ki_bonus = rand(25,140)
						st_bonus = rand(85,200)
						de_bonus = rand(40,130)
					if("Half Saiyan")
						powerlevel_bonus = rand(100,400)
						ki_bonus = rand(25,140)
						st_bonus = rand(40,130)
						de_bonus = rand(85,200)
					if("Changling")
						powerlevel_bonus = rand(100,400)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(40,130)
					if("Human")
						powerlevel_bonus = rand(65,200)
						ki_bonus = rand(25,140)
						st_bonus = rand(85,200)
						de_bonus = rand(85,200)
					if("Tuffle")
						powerlevel_bonus = rand(65,200)
						ki_bonus = rand(25,140)
						st_bonus = rand(85,200)
						de_bonus = rand(85,200)
					if("Demon")
						powerlevel_bonus = rand(65,200)
						ki_bonus = rand(100,400)
						st_bonus = rand(85,200)
						de_bonus = rand(40,130)
					if("Bio-Android")
						powerlevel_bonus = rand(100,400)
						ki_bonus = rand(25,140)
						st_bonus = rand(85,200)
						de_bonus = rand(40,130)
					if("Majin")
						powerlevel_bonus = rand(100,400)
						ki_bonus = rand(65,200)
						st_bonus = rand(25,85)
						de_bonus = rand(85,200)
					if("Namek")
						powerlevel_bonus = rand(65,200)
						ki_bonus = rand(100,400)
						st_bonus = rand(25,85)
						de_bonus = rand(85,200)
					if("Android")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("Unknown")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("Dark Angel")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("Bojack")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("Legendary Saiyan")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("Kai")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("Bio Warrior")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Namek")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Saibaman")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Cooler")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,500)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,250)//low stat 1
						ki_bonus = rand(30,400)//high stat
						st_bonus = rand(40,300)//average stat 2
						de_bonus = rand(20,350)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(20,250)//high stat 1
						ki_bonus = rand(30,350)//low stat
						st_bonus = rand(50,250)//average stat 2
						de_bonus = rand(20,290)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(60,250)//low stat 1
						ki_bonus = rand(30,400)//high stat
						st_bonus = rand(40,300)//average stat 2
						de_bonus = rand(20,350)//high stat
					if("Hatchhyack")
						powerlevel_bonus = rand(60,250)//low stat 1
						ki_bonus = rand(30,400)//high stat
						st_bonus = rand(40,300)//average stat 2
						de_bonus = rand(20,350)//high stat
					if("Hybrid")
						powerlevel_bonus = rand(20,230)//high stat 1
						ki_bonus = rand(30,300)//low stat
						st_bonus = rand(50,400)//average stat 2
						de_bonus = rand(20,450)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(20,850)//high stat 1
						ki_bonus = rand(30,600)//low stat
						st_bonus = rand(50,700)//average stat 2
						de_bonus = rand(20,850)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(20,750)//high stat 1
						ki_bonus = rand(30,800)//low stat
						st_bonus = rand(50,600)//average stat 2
						de_bonus = rand(20,550)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("Female Kai")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
					if("KooG KinG")
						powerlevel_bonus = rand(25,140)
						ki_bonus = rand(100,400)
						st_bonus = rand(40,130)
						de_bonus = rand(85,130)
			if(3)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(300,700)
						ki_bonus = rand(100,250)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Half Saiyan")
						powerlevel_bonus = rand(300,700)
						ki_bonus = rand(100,250)
						st_bonus = rand(150,400)
						de_bonus = rand(200,600)
					if("Changling")
						powerlevel_bonus = rand(300,700)
						ki_bonus = rand(300,700)
						st_bonus = rand(150,400)
						de_bonus = rand(100,250)
					if("Human")
						powerlevel_bonus = rand(200,600)
						ki_bonus = rand(100,250)
						st_bonus = rand(200,600)
						de_bonus = rand(200,600)
					if("Tuffle")
						powerlevel_bonus = rand(200,600)
						ki_bonus = rand(100,250)
						st_bonus = rand(200,600)
						de_bonus = rand(200,600)
					if("Demon")
						powerlevel_bonus = rand(200,600)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(100,250)
					if("Bio-Android")
						powerlevel_bonus = rand(300,700)
						ki_bonus = rand(100,250)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Majin")
						powerlevel_bonus = rand(300,700)
						ki_bonus = rand(200,600)
						st_bonus = rand(100,250)
						de_bonus = rand(200,600)
					if("Namek")
						powerlevel_bonus = rand(200,600)
						ki_bonus = rand(300,700)
						st_bonus = rand(100,250)
						de_bonus = rand(200,600)
					if("Android")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Unknown")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Dark Angel")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Bojack")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Legendary Saiyan")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Kai")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Bio Warrior")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Namek")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Saibaman")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Cooler")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,200)//low stat
						st_bonus = rand(40,200)//high stat 2
						de_bonus = rand(20,500)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,550)//low stat 1
						ki_bonus = rand(30,500)//high stat
						st_bonus = rand(40,500)//average stat 2
						de_bonus = rand(20,550)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(20,750)//high stat 1
						ki_bonus = rand(30,450)//low stat
						st_bonus = rand(50,250)//average stat 2
						de_bonus = rand(20,690)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,200)//low stat
						st_bonus = rand(40,200)//high stat 2
						de_bonus = rand(20,500)//average stat
					if("Hatchhyack")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,200)//low stat
						st_bonus = rand(40,200)//high stat 2
						de_bonus = rand(20,500)//average stat
					if("Hybrid")
						powerlevel_bonus = rand(20,730)//high stat 1
						ki_bonus = rand(30,500)//low stat
						st_bonus = rand(50,600)//average stat 2
						de_bonus = rand(20,750)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(30,850)//high stat 1
						ki_bonus = rand(30,600)//low stat
						st_bonus = rand(50,700)//average stat 2
						de_bonus = rand(40,850)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(50,750)//high stat 1
						ki_bonus = rand(30,800)//low stat
						st_bonus = rand(50,600)//average stat 2
						de_bonus = rand(40,550)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("Female Kai")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
					if("KooG KinG")
						powerlevel_bonus = rand(100,250)
						ki_bonus = rand(300,700)
						st_bonus = rand(200,600)
						de_bonus = rand(150,400)
			if(4)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(700,1200)
						ki_bonus = rand(300,600)
						st_bonus = rand(600,1000)
						de_bonus = rand(400,750)
					if("Half Saiyan")
						powerlevel_bonus = rand(700,1200)
						ki_bonus = rand(300,600)
						st_bonus = rand(400,750)
						de_bonus = rand(600,1000)
					if("Changling")
						powerlevel_bonus = rand(700,1200)
						ki_bonus = rand(700,1200)
						st_bonus = rand(400,750)
						de_bonus = rand(200,450)
					if("Human")
						powerlevel_bonus = rand(600,1000)
						ki_bonus = rand(300,600)
						st_bonus = rand(600,1000)
						de_bonus = rand(600,1000)
					if("Tuffle")
						powerlevel_bonus = rand(600,1000)
						ki_bonus = rand(300,600)
						st_bonus = rand(600,1000)
						de_bonus = rand(600,1000)
					if("Demon")
						powerlevel_bonus = rand(600,1000)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Bio-Android")
						powerlevel_bonus = rand(700,1200)
						ki_bonus = rand(300,600)
						st_bonus = rand(600,1000)
						de_bonus = rand(400,750)
					if("Majin")
						powerlevel_bonus = rand(700,1200)
						ki_bonus = rand(600,1000)
						st_bonus = rand(200,450)
						de_bonus = rand(600,1000)
					if("Namek")
						powerlevel_bonus = rand(600,1000)
						ki_bonus = rand(700,1200)
						st_bonus = rand(200,450)
						de_bonus = rand(600,1000)
					if("Android")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Unknown")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Dark Angel")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Bojack")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Legendary Saiyan")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Kai")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Bio Warrior")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Namek")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Saibaman")
						powerlevel_bonus = rand(60,200)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Cooler")
						powerlevel_bonus = rand(90,200)//high stat 1
						ki_bonus = rand(50,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(50,500)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,550)//low stat 1
						ki_bonus = rand(30,500)//high stat
						st_bonus = rand(40,500)//average stat 2
						de_bonus = rand(20,550)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(50,750)//high stat 1
						ki_bonus = rand(60,450)//low stat
						st_bonus = rand(70,250)//average stat 2
						de_bonus = rand(50,690)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(50,750)//high stat 1
						ki_bonus = rand(60,450)//low stat
						st_bonus = rand(70,250)//average stat 2
						de_bonus = rand(50,690)//average stat
					if("Hatchhyack")
						powerlevel_bonus = rand(50,750)//high stat 1
						ki_bonus = rand(60,450)//low stat
						st_bonus = rand(70,250)//average stat 2
						de_bonus = rand(50,690)//average stat
					if("Hybrid")
						powerlevel_bonus = rand(20,730)//high stat 1
						ki_bonus = rand(30,700)//low stat
						st_bonus = rand(50,700)//average stat 2
						de_bonus = rand(20,750)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(30,850)//high stat 1
						ki_bonus = rand(30,600)//low stat
						st_bonus = rand(50,700)//average stat 2
						de_bonus = rand(40,850)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(50,750)//high stat 1
						ki_bonus = rand(30,800)//low stat
						st_bonus = rand(50,600)//average stat 2
						de_bonus = rand(40,550)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("Female Kai")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
					if("KooG KinG")
						powerlevel_bonus = rand(300,600)
						ki_bonus = rand(700,1200)
						st_bonus = rand(600,1000)
						de_bonus = rand(200,450)
			if(5)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(1400,3000)
						ki_bonus = rand(700,1300)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Half Saiyan")
						powerlevel_bonus = rand(1400,3000)
						ki_bonus = rand(700,1300)
						st_bonus = rand(700,1200)
						de_bonus = rand(1000,1700)
					if("Changling")
						powerlevel_bonus = rand(1400,3000)
						ki_bonus = rand(1400,3000)
						st_bonus = rand(700,1200)
						de_bonus = rand(450,900)
					if("Human")
						powerlevel_bonus = rand(1000,2500)
						ki_bonus = rand(700,1300)
						st_bonus = rand(1000,1700)
						de_bonus = rand(1000,1700)
					if("Tuffle")
						powerlevel_bonus = rand(1000,2500)
						ki_bonus = rand(700,1300)
						st_bonus = rand(1000,1700)
						de_bonus = rand(1000,1700)
					if("Demon")
						powerlevel_bonus = rand(1000,2500)
						ki_bonus = rand(1400,3000)
						st_bonus = rand(1000,1700)
						de_bonus = rand(450,900)
					if("Bio-Android")
						powerlevel_bonus = rand(1400,3000)
						ki_bonus = rand(700,1300)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Majin")
						powerlevel_bonus = rand(1400,3000)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(450,900)
						de_bonus = rand(1000,1700)
					if("Namek")
						powerlevel_bonus = rand(1000,2500)
						ki_bonus = rand(1400,3000)
						st_bonus = rand(450,900)
						de_bonus = rand(1000,1700)
					if("Android")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Unknown")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Dark Angel")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Bojack")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Legendary Saiyan")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Kai")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Bio Warrior")
						powerlevel_bonus = rand(1000,2000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Namek")
						powerlevel_bonus = rand(1000,2000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Saibaman")
						powerlevel_bonus = rand(1000,2000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Cooler")
						powerlevel_bonus = rand(90,200)//high stat 1
						ki_bonus = rand(50,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(50,500)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,950)//low stat 1
						ki_bonus = rand(30,1000)//high stat
						st_bonus = rand(40,1200)//average stat 2
						de_bonus = rand(20,1550)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(50,2750)//high stat 1
						ki_bonus = rand(60,1450)//low stat
						st_bonus = rand(70,1250)//average stat 2
						de_bonus = rand(50,1690)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Hatchhyack")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Hybrid")
						powerlevel_bonus = rand(420,1730)//high stat 1
						ki_bonus = rand(330,1700)//low stat
						st_bonus = rand(250,1700)//average stat 2
						de_bonus = rand(120,1750)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(430,1850)//high stat 1
						ki_bonus = rand(530,1600)//low stat
						st_bonus = rand(450,1700)//average stat 2
						de_bonus = rand(140,1850)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(350,750)//high stat 1
						ki_bonus = rand(330,1800)//low stat
						st_bonus = rand(350,1600)//average stat 2
						de_bonus = rand(340,1550)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("Female Kai")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
					if("KooG KinG")
						powerlevel_bonus = rand(700,1300)
						ki_bonus = rand(1000,2500)
						st_bonus = rand(1000,1700)
						de_bonus = rand(700,1200)
			if(6)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(3000,5000)
						ki_bonus = rand(1500,3400)
						st_bonus = rand(1750,3000)
						de_bonus = rand(1500,2250)
					if("Half Saiyan")
						powerlevel_bonus = rand(3000,5000)
						ki_bonus = rand(1500,3400)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Changling")
						powerlevel_bonus = rand(3000,5000)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(900,1400)
					if("Human")
						powerlevel_bonus = rand(2200,4200)
						ki_bonus = rand(1500,3400)
						st_bonus = rand(1750,3000)
						de_bonus = rand(1750,3000)
					if("Tuffle")
						powerlevel_bonus = rand(2200,4200)
						ki_bonus = rand(1500,3400)
						st_bonus = rand(1750,3000)
						de_bonus = rand(1750,3000)
					if("Demon")
						powerlevel_bonus = rand(2200,4200)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1750,3000)
						de_bonus = rand(900,1400)
					if("Bio-Android")
						powerlevel_bonus = rand(3000,5000)
						ki_bonus = rand(1500,3400)
						st_bonus = rand(1750,3000)
						de_bonus = rand(1500,2250)
					if("Majin")
						powerlevel_bonus = rand(3000,5000)
						ki_bonus = rand(2200,4200)
						st_bonus = rand(900,1400)
						de_bonus = rand(1750,3000)
					if("Namek")
						powerlevel_bonus = rand(2200,4200)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(900,1400)
						de_bonus = rand(1750,3000)
					if("Android")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Unknown")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Dark Angel")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Bojack")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Legendary Saiyan")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Kai")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Bio Warrior")
						powerlevel_bonus = rand(2000,4000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Namek")
						powerlevel_bonus = rand(2000,4000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Saibaman")
						powerlevel_bonus = rand(2000,4000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Cooler")
						powerlevel_bonus = rand(1900,4200)//high stat 1
						ki_bonus = rand(2050,3100)//low stat
						st_bonus = rand(2040,3100)//high stat 2
						de_bonus = rand(2050,3500)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,3950)//low stat 1
						ki_bonus = rand(30,5000)//high stat
						st_bonus = rand(40,3200)//average stat 2
						de_bonus = rand(20,5550)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(1950,2750)//high stat 1
						ki_bonus = rand(560,1450)//low stat
						st_bonus = rand(570,1250)//average stat 2
						de_bonus = rand(550,1690)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Hatchhyack")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Hybrid")
						powerlevel_bonus = rand(2420,4730)//high stat 1
						ki_bonus = rand(3330,4700)//low stat
						st_bonus = rand(3250,3700)//average stat 2
						de_bonus = rand(3120,5750)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(430,4850)//high stat 1
						ki_bonus = rand(3530,4600)//low stat
						st_bonus = rand(3450,4700)//average stat 2
						de_bonus = rand(3140,4850)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(4650,5750)//high stat 1
						ki_bonus = rand(3330,3800)//low stat
						st_bonus = rand(3350,4600)//average stat 2
						de_bonus = rand(3340,5440)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("Female Kai")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
					if("KooG KinG")
						powerlevel_bonus = rand(1500,3400)
						ki_bonus = rand(3000,5000)
						st_bonus = rand(1500,2250)
						de_bonus = rand(1750,3000)
			if(7)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(9000,13000)
						ki_bonus = rand(4500,6500)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Half Saiyan")
						powerlevel_bonus = rand(9000,13000)
						ki_bonus = rand(4500,6500)
						st_bonus = rand(2500,4000)
						de_bonus = rand(3000,5000)
					if("Changling")
						powerlevel_bonus = rand(9000,13000)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(2500,4000)
						de_bonus = rand(1500,2500)
					if("Human")
						powerlevel_bonus = rand(7000,9000)
						ki_bonus = rand(4500,6500)
						st_bonus = rand(3000,5000)
						de_bonus = rand(3000,5000)
					if("Tuffle")
						powerlevel_bonus = rand(7000,9000)
						ki_bonus = rand(4500,6500)
						st_bonus = rand(3000,5000)
						de_bonus = rand(3000,5000)
					if("Demon")
						powerlevel_bonus = rand(7000,9000)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(1500,2500)
					if("Bio-Android")
						powerlevel_bonus = rand(9000,13000)
						ki_bonus = rand(4500,6500)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Majin")
						powerlevel_bonus = rand(9000,13000)
						ki_bonus = rand(7000,9000)
						st_bonus = rand(1500,2500)
						de_bonus = rand(3000,5000)
					if("Namek")
						powerlevel_bonus = rand(7000,9000)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(1500,2500)
						de_bonus = rand(3000,5000)
					if("Android")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Unknown")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Dark Angel")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Bojack")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Legendary Saiyan")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Kai")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Bio Warrior")
						powerlevel_bonus = rand(6000,9000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Dark Namek")
						powerlevel_bonus = rand(6000,9000)//high stat 1
						ki_bonus = rand(10,100)//low stat
						st_bonus = rand(40,100)//high stat 2
						de_bonus = rand(20,50)//average stat
					if("Saibaman")
						powerlevel_bonus = rand(6000,9000)//high stat 1
						ki_bonus = rand(200,800)//low stat
						st_bonus = rand(400,700)//high stat 2
						de_bonus = rand(200,500)//average stat
					if("Cooler")
						powerlevel_bonus = rand(5900,9200)//high stat 1
						ki_bonus = rand(2050,3100)//low stat
						st_bonus = rand(2040,3100)//high stat 2
						de_bonus = rand(2050,3500)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,7950)//low stat 1
						ki_bonus = rand(30,9000)//high stat
						st_bonus = rand(40,3200)//average stat 2
						de_bonus = rand(20,6550)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(6950,10750)//high stat 1
						ki_bonus = rand(6560,11450)//low stat
						st_bonus = rand(5570,11250)//average stat 2
						de_bonus = rand(4550,11690)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(9000,13000)
						ki_bonus = rand(4500,6500)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Hatchhyack")
						powerlevel_bonus = rand(9000,13000)
						ki_bonus = rand(4500,6500)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Hybrid")
						powerlevel_bonus = rand(7420,14730)//high stat 1
						ki_bonus = rand(13330,14700)//low stat
						st_bonus = rand(13250,13700)//average stat 2
						de_bonus = rand(13120,15750)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(9430,9850)//high stat 1
						ki_bonus = rand(3530,9600)//low stat
						st_bonus = rand(3450,11700)//average stat 2
						de_bonus = rand(3140,14850)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(14650,15750)//high stat 1
						ki_bonus = rand(6330,13800)//low stat
						st_bonus = rand(6350,9600)//average stat 2
						de_bonus = rand(7340,9440)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("Female Kai")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
					if("KooG KinG")
						powerlevel_bonus = rand(4500,6500)
						ki_bonus = rand(9000,13000)
						st_bonus = rand(3000,5000)
						de_bonus = rand(2500,4000)
			if(8)
				switch(src.race)
					if("Saiyan")
						powerlevel_bonus = rand(18000,50000)
						ki_bonus = rand(10000,25000)
						st_bonus = rand(1800,2800)
						de_bonus = rand(1000,2200)
					if("Half Saiyan")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Changling")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Human")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Tuffle")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Demon")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Bio-Android")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Majin")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Namek")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Android")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Unknown")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Dark Angel")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Bojack")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Legendary Saiyan")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Kai")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Bio Warrior")
						powerlevel_bonus = rand(25000,30000)
						ki_bonus = rand(25000,30000)
						st_bonus = rand(900,1500)
						de_bonus = rand(900,1500)
					if("Dark Namek")
						powerlevel_bonus = rand(25000,30000)
						ki_bonus = rand(25000,30000)
						st_bonus = rand(900,1500)
						de_bonus = rand(900,1500)
					if("Saibaman")
						powerlevel_bonus = rand(25000,30000)
						ki_bonus = rand(25000,30000)
						st_bonus = rand(900,1500)
						de_bonus = rand(900,1500)
					if("Cooler")
						powerlevel_bonus = rand(21900,44200)//high stat 1
						ki_bonus = rand(2050,3100)//low stat
						st_bonus = rand(22040,43100)//high stat 2
						de_bonus = rand(2050,3500)//average stat
					if("Dragon")
						powerlevel_bonus = rand(60,37950)//low stat 1
						ki_bonus = rand(30,40000)//high stat
						st_bonus = rand(40,8200)//average stat 2
						de_bonus = rand(20,40550)//high stat
					if("Cyborg")
						powerlevel_bonus = rand(26950,40750)//high stat 1
						ki_bonus = rand(36560,41450)//low stat
						st_bonus = rand(25570,31250)//average stat 2
						de_bonus = rand(24550,31690)//average stat
					if("Death Angel")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Hatchhyack")
						powerlevel_bonus = rand(25000,30000)
						ki_bonus = rand(25000,30000)
						st_bonus = rand(900,1500)
						de_bonus = rand(900,1500)
					if("Hybrid")
						powerlevel_bonus = rand(14420,34730)//high stat 1
						ki_bonus = rand(13330,34700)//low stat
						st_bonus = rand(33250,43700)//average stat 2
						de_bonus = rand(23120,45750)//average stat
					if("Makenshi")
						powerlevel_bonus = rand(29430,39850)//high stat 1
						ki_bonus = rand(13530,29600)//low stat
						st_bonus = rand(13450,31700)//average stat 2
						de_bonus = rand(23140,34850)//average stat
					if("Dark Makenshi")
						powerlevel_bonus = rand(44650,55750)//high stat 1
						ki_bonus = rand(26330,13800)//low stat
						st_bonus = rand(16350,19600)//average stat 2
						de_bonus = rand(37340,19440)//average stat
					if("Mystic Roisu")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("Female Kai")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)
					if("KooG KinG")
						powerlevel_bonus = rand(15000,30000)
						ki_bonus = rand(15000,30000)
						st_bonus = rand(500,1500)
						de_bonus = rand(500,1500)



		src.exp -= src.tnl
		src.level ++
		src.level_tp ++
		src.level_chance ++


		if(src.level_tp >= 5)
			src.tp += 1
			src.level_tp = 0

		if(src.kk_quest2_start && !src.kk_quest2_complete)
			src.Kai_levels += 1

		if(src.level_chance >= 1)
			var/chance = rand(1,5)
			var/chance_up = rand(1,2)

			if(chance == 1)
				if(src.block_max < 66)
					src.block += chance_up
					src.block_max += chance_up
					src.level_chance = 0
			if(chance == 2)
				if(src.reflect_max < 66)
					src.reflect += chance_up
					src.reflect_max += chance_up
					src.level_chance = 0
			if(chance == 3)
				if(src.dodge_max < 66)
					src.dodge += chance_up
					src.dodge_max += chance_up
					src.level_chance = 0
			if(chance == 4)
				if(src.critical_max < 66)
					src.critical += chance_up
					src.critical_max += chance_up
					src.level_chance = 0
			if(chance == 5)
				if(src.counter_max < 66)
					src.counter += chance_up
					src.counter_max += chance_up
					src.level_chance = 0


		src.powerlevel_max += powerlevel_bonus
		src.ki_max += ki_bonus
		src.unarmed_max += 5
		src.ki_skill_max  += 5

		src.strength += st_bonus
		src.defence += de_bonus
		src.strength_max += st_bonus
		src.defence_max += de_bonus
		src.Mode()


		if(src.train_chromosome)
			spawn(5) src.Train_SSJ()

		spawn(5) src.Skill_Gain()
		spawn(5) src.Quiet_Level_Up()



