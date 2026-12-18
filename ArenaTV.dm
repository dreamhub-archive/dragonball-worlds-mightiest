mob/var/tv_on = 0
mob/verb/Earth_Arena_TV_()
	set category = "Channels"
	if(usr.tv_on == 0)
		usr.client.eye = locate(104,19,1)
		usr.client.perspective |= EYE_PERSPECTIVE
		usr.tv_on = 1
	else
		usr.client.eye = usr
		usr.client.perspective &= ~EYE_PERSPECTIVE
		usr.tv_on = 0