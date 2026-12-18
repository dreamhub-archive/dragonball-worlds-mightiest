mob/proc

	title_music()

		var/music_choose = 0
		music_choose += rand(1,12)
		switch(music_choose)
			if(1)
				usr << sound('84505366.mid')
				music_choose = 0
				..()


			if(2)
				usr << sound('DEP UNK.mid')
				music_choose = 0
				..()

			if(3)
				usr << sound('dragon7.mid')
				music_choose = 0
				..()

			if(4)
				usr << sound('Game Theme #2.mid')
				music_choose = 0
				..()

			if(5)
				usr << sound('tapion.mid')
				music_choose = 0
				..()

			if(6)
				usr << sound('trunks.mid')
				music_choose = 0
				..()

			if(7)
				usr << sound('Unknown Title.mid')
				music_choose = 0
				..()

			if(8)
				usr << sound('Unknown22.mid')
				music_choose = 0
				..()

			if(9)
				usr << sound('concert.mid')
				music_choose = 0
				..()
			if(10)
				usr << sound('Title.wav')
				music_choose = 0
				..()
			if(11)
				usr << sound('destructiomus.wav')
				music_choose = 0
				..()
			if(12)
				usr << sound('legacy of goku 2 opening.wav')
				music_choose = 0
				..()



mob/PC/proc
	self_music_choose()
		set name="Select Music"
		var/music_choose = input("Which music file would you like to listen to?")in list("OFF","1","2","3","4","5","6","7","8","9","10","11","12",)

		if(music_choose == "OFF")
			usr << sound(null)
			..()
		if(music_choose == "1")
			usr << sound(null)
			usr << sound('84505366.mid')
			music_choose = 0
			..()

		if(music_choose == "2")
			usr << sound(null)
			usr << sound('DEP UNK.mid')
			music_choose = 0
			..()

		if(music_choose == "3")
			usr << sound(null)
			usr << sound('dragon7.mid')
			music_choose = 0
			..()

		if(music_choose == "4")
			usr << sound(null)
			usr << sound('Game Theme #2.mid')
			music_choose = 0
			..()

		if(music_choose == "5")
			usr << sound(null)
			usr << sound('tapion.mid')
			music_choose = 0
			..()

		if(music_choose == "6")
			usr << sound(null)
			usr << sound('trunks.mid')
			music_choose = 0
			..()

		if(music_choose == "7")
			usr << sound(null)
			usr << sound('Unknown Title.mid')
			music_choose = 0
			..()

		if(music_choose == "8")
			usr << sound(null)
			usr << sound('Unknown22.mid')
			music_choose = 0
			..()

		if(music_choose == "9")
			usr << sound(null)
			usr << sound('concert.mid')
			music_choose = 0
			..()

		if(music_choose == "10")
			usr << sound(null)
			usr << sound('Title.wav')
			music_choose = 0
			..()
		if(music_choose == "11")
			usr << sound(null)
			usr << sound('destructiomus.wav')
			music_choose = 0
			..()
		if(music_choose == "12")
			usr << sound(null)
			usr << sound('legacy of goku 2 opening.wav')
			music_choose = 0
			..()