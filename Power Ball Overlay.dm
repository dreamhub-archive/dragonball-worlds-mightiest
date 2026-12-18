


/obj/techs/Overlays/Power_Ball_Smallz

    icon = 'PowerBall.dmi'
    icon_state = "6"
    density = 0
    layer = 999

    New()
        pixel_y = 64

/obj/techs/Overlays/Power_Ball_Centerz

    icon = 'PowerBall.dmi'
    icon_state = "vb center"
    density = 0
    layer = 999

    New()
        pixel_y = 64
        pixel_x = 0
        src.overlays += new/obj/techs/Overlays/Power_Ball_Top_Leftz
        src.overlays += new/obj/techs/Overlays/Power_Ball_Topz
        src.overlays += new/obj/techs/Overlays/Power_Ball_Top_Rightz
        src.overlays += new/obj/techs/Overlays/Power_Ball_Middle_Leftz
        src.overlays += new/obj/techs/Overlays/Power_Ball_Middle_Rightz
        src.overlays += new/obj/techs/Overlays/Power_Ball_Bottom_Rightz
        src.overlays += new/obj/techs/Overlays/Power_Ball_Bottom_Leftz
        src.overlays += new/obj/techs/Overlays/Power_Ball_Bottomz

/obj/techs/Overlays/Power_Ball_Top_Rightz

    icon = 'PowerBall.dmi'
    icon_state = "vb top 3"
    density = 0
    layer = 999

    New()
        pixel_y = 32
        pixel_x = 32


/obj/techs/Overlays/Power_Ball_Topz

    icon = 'PowerBall.dmi'
    icon_state = "vb top 2"
    density = 0
    layer = 999

    New()
        pixel_y = 32
        pixel_x = 0


/obj/techs/Overlays/Power_Ball_Top_Leftz

    icon = 'PowerBall.dmi'
    icon_state = "vb top 1"
    density = 0
    layer = 999

    New()
        pixel_y = 32
        pixel_x = -32



/obj/techs/Overlays/Power_Ball_Middle_Leftz

    icon = 'PowerBall.dmi'
    icon_state = "vb side 1"
    density = 0
    layer = 999

    New()
        pixel_x = -32


/obj/techs/Overlays/Power_Ball_Middle_Rightz

    icon = 'PowerBall.dmi'
    icon_state = "vb side 2"
    density = 0
    layer = 999

    New()
        pixel_x = 32


/obj/techs/Overlays/Power_Ball_Bottom_Rightz

    icon = 'PowerBall.dmi'
    icon_state = "vb bottom 3"
    density = 0
    layer = 999

    New()
        pixel_x = 32
        pixel_y = -32


/obj/techs/Overlays/Power_Ball_Bottom_Leftz

    icon = 'PowerBall.dmi'
    icon_state = "vb bottom 1"
    density = 0
    layer = 999

    New()
        pixel_x = -32
        pixel_y = -32


/obj/techs/Overlays/Power_Ball_Bottomz

    icon = 'PowerBall.dmi'
    icon_state = "vb bottom 2"
    density = 0
    layer = 999

    New()
        pixel_y = -32
mob
    var
        small_Power_ballz = new/obj/techs/Overlays/Power_Ball_Smallz
        big_Power_ballz = new/obj/techs/Overlays/Power_Ball_Centerz