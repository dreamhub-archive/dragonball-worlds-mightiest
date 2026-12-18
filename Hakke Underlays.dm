/obj/techs/Underlays/Hakke_Smallz

    icon = 'HakkeCenter.dmi'
    icon_state = ""
    density = 0
    layer = 4

    New()
        pixel_y = 0

/obj/techs/Underlays/Hakke_Centerz

    icon = 'HakkeCenter.dmi'
    icon_state = ""
    density = 0
    layer = 4

    New()
        pixel_y = 0
        pixel_x = 0
        src.underlays += new/obj/techs/Underlays/Hakke_Top_Leftz
        src.underlays += new/obj/techs/Underlays/Hakke_Topz
        src.underlays += new/obj/techs/Underlays/Hakke_Top_Rightz
        src.underlays += new/obj/techs/Underlays/Hakke_Middle_Leftz
        src.underlays += new/obj/techs/Underlays/Hakke_Middle_Rightz
        src.underlays += new/obj/techs/Underlays/Hakke_Bottom_Rightz
        src.underlays += new/obj/techs/Underlays/Hakke_Bottom_Leftz
        src.underlays += new/obj/techs/Underlays/Hakke_Bottomz

/obj/techs/Underlays/Hakke_Top_Rightz

    icon = 'hakke64.dmi'
    icon_state = "11"
    density = 0
    layer = 4

    New()
        pixel_y = 32
        pixel_x = 32


/obj/techs/Underlays/Hakke_Topz

    icon = 'hakke64.dmi'
    icon_state = "10"
    density = 0
    layer = 4

    New()
        pixel_y = 32
        pixel_x = 0


/obj/techs/Underlays/Hakke_Top_Leftz

    icon = 'hakke64.dmi'
    icon_state = "9"
    density = 0
    layer = 4

    New()
        pixel_y = 32
        pixel_x = -32



/obj/techs/Underlays/Hakke_Middle_Leftz

    icon = 'hakke64.dmi'
    icon_state = "6"
    density = 0
    layer = 4

    New()
        pixel_x = -32


/obj/techs/Underlays/Hakke_Middle_Rightz

    icon = 'hakke64.dmi'
    icon_state = "8"
    density = 0
    layer = 4

    New()
        pixel_x = 32


/obj/techs/Underlays/Hakke_Bottom_Rightz

    icon = 'hakke64.dmi'
    icon_state = "5"
    density = 0
    layer = 4

    New()
        pixel_x = 32
        pixel_y = -32


/obj/techs/Underlays/Hakke_Bottom_Leftz

    icon = 'hakke64.dmi'
    icon_state = "3"
    density = 0
    layer = 4

    New()
        pixel_x = -32
        pixel_y = -32


/obj/techs/Underlays/Hakke_Bottomz

    icon = 'hakke64.dmi'
    icon_state = "4"
    density = 0
    layer = 4

    New()
        pixel_y = -32
mob
    var
        small_hakke = new/obj/techs/Underlays/Hakke_Smallz
        big_hakke = new/obj/techs/Underlays/Hakke_Centerz