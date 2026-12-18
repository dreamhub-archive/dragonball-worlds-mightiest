mob/var/frozen = 0
mob/var/speeding = 0

mob/PC/Move()

	if(src.frozen)
		return 0

	if(src.wrapped)
		return 0

	if(src.donut_wrapped)
		return 0

	var/delay = src.speed
	var/buku_speed = src.speed - 2

	if(buku_speed < 0)
		buku_speed = 0

	if(src.speeding <= 0)
		src.speeding = 1
		..()
		if(src.buku)
			sleep((buku_speed))
			src.speeding = 0
		else
			sleep(delay)
			src.speeding = 0
	else
		return


mob/verb/FastNorth()
  set hidden = 1
  set instant = 2
  flick("run[usr.icon_state]",usr)
  usr.Move(get_step(usr,NORTH), NORTH)
  flick("[usr.icon_state]",usr)

mob/verb/FastSouth()
  set hidden = 1
  set instant = 2
  flick("run[usr.icon_state]",usr)
  usr.Move(get_step(usr,SOUTH), SOUTH)
  flick("[usr.icon_state]",usr)

mob/verb/FastEast()
  set hidden = 1
  set instant = 2
  flick("run[usr.icon_state]",usr)
  usr.Move(get_step(usr,EAST), EAST)
  flick("[usr.icon_state]",usr)

mob/verb/FastWest()
  set hidden = 1
  set instant = 2
  flick("run[usr.icon_state]",usr)
  usr.Move(get_step(usr,WEST), WEST)
  flick("[usr.icon_state]",usr)