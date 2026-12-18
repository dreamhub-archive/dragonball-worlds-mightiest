


/obj/techs/Overlays/Ultimate_Revenge_Ball_Small

    icon = 'Ultimate Revenge Ball.dmi'
    icon_state = "small revenge bomb"
    density = 0
    layer = 999

    New()
        pixel_y = 64

/obj/techs/Overlays/Ultimate_Revenge_Ball_Center

    icon = 'Ultimate Revenge Ball.dmi'
    icon_state = "sb center"
    density = 0
    layer = 999

    New()
        pixel_y = 64
        pixel_x = 0
        src.overlays += new/obj/techs/Overlays/Ultimate_Revenge_Ball_Top_Left
        src.overlays += new/obj/techs/Overlays/Ultimate_Revenge_Ball_Top
        src.overlays += new/obj/techs/Overlays/Ultimate_Revenge_Ball_Top_Right
        src.overlays += new/obj/techs/Overlays/Ultimate_Revenge_Ball_Middle_Left
        src.overlays += new/obj/techs/Overlays/Ultimate_Revenge_Ball_Middle_Right
        src.overlays += new/obj/techs/Overlays/Ultimate_Revenge_Ball_Bottom_Right
        src.overlays += new/obj/techs/Overlays/Ultimate_Revenge_Ball_Bottom_Left
        src.overlays += new/obj/techs/Overlays/Ultimate_Revenge_Ball_Bottom

/obj/techs/Overlays/Ultimate_Revenge_Ball_Top_Right

    icon = 'Ultimate Revenge Ball.dmi'
    icon_state = "sb top 3"
    density = 0
    layer = 999

    New()
        pixel_y = 32
        pixel_x = 32


/obj/techs/Overlays/Ultimate_Revenge_Ball_Top

    icon = 'Ultimate Revenge Ball.dmi'
    icon_state = "sb top 2"
    density = 0
    layer = 999

    New()
        pixel_y = 32
        pixel_x = 0


/obj/techs/Overlays/Ultimate_Revenge_Ball_Top_Left

    icon = 'Ultimate Revenge Ball.dmi'
    icon_state = "sb top 1"
    density = 0
    layer = 999

    New()
        pixel_y = 32
        pixel_x = -32



/obj/techs/Overlays/Ultimate_Revenge_Ball_Middle_Left

    icon = 'Ultimate Revenge Ball.dmi'
    icon_state = "sb side 1"
    density = 0
    layer = 999

    New()
        pixel_x = -32


/obj/techs/Overlays/Ultimate_Revenge_Ball_Middle_Right

    icon = 'Ultimate Revenge Ball.dmi'
    icon_state = "sb side 2"
    density = 0
    layer = 999

    New()
        pixel_x = 32


/obj/techs/Overlays/Ultimate_Revenge_Ball_Bottom_Right

    icon = 'Ultimate Revenge Ball.dmi'
    icon_state = "sb bottom 3"
    density = 0
    layer = 999

    New()
        pixel_x = 32
        pixel_y = -32


/obj/techs/Overlays/Ultimate_Revenge_Ball_Bottom_Left

    icon = 'Ultimate Revenge Ball.dmi'
    icon_state = "sb bottom 1"
    density = 0
    layer = 999

    New()
        pixel_x = -32
        pixel_y = -32


/obj/techs/Overlays/Ultimate_Revenge_Ball_Bottom

    icon = 'Ultimate Revenge Ball.dmi'
    icon_state = "sb bottom 2"
    density = 0
    layer = 999

    New()
        pixel_y = -32
mob
    var
        small_Ultimate_Revenge_Ball = new/obj/techs/Overlays/Ultimate_Revenge_Ball_Small
        big_Ultimate_Revenge_Ball = new/obj/techs/Overlays/Ultimate_Revenge_Ball_Center