mob/learn/verb
	Kill_Everyone()
		set category = "Admin Techs"

		for(var/mob/M in world)
			if(!M.client) continue
			if(usr==M)continue
			world << {"<pre><strong><font color = red><font size = 2>[src.name] <font color = white>Begins to Concentrate..."}
			sleep(5)
			world << {"<pre><strong><font color = red><font size = 2>[src.name] <font color = white>Calls Upon the Power of the Dragons!!!"}
			sleep(5)
			world << {"<pre><strong><font color = red><font size = 2>[src.name] <font color = white>Has Wished for everyone to have a bomb implanted in there chest!"}
			sleep(5)
			world << {"<pre><strong><font color = red><font size = 2>[src.name] <font color = white>Self Destruct in..."}
			sleep(5)
			world << {"<pre><strong><font color = yellow><font size = 3>Five..."}
			sleep(10)
			world << {"<pre><strong><font color = yellow><font size = 3>Four..."}
			sleep(10)
			world << {"<pre><strong><font color = yellow><font size = 3>Three..."}
			sleep(10)
			world << {"<pre><strong><font color = yellow><font size = 3>Two..."}
			sleep(10)
			world << {"<pre><strong><font color = yellow><font size = 3>One..."}
			M.loc = locate(55,8,3)
			M.dead = 1
			M.overlays += usr.halo
			world << {"<pre><strong><font color = red><font size = 5>[src.name] <font color = white>Has OWNED everyone!!!"}
