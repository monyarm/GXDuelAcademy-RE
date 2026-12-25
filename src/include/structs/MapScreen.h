#ifndef MAP_SCREEN_H
#define MAP_SCREEN_H

#include "structs/PdaMail.h"
#include "structs/Sprite.h"
#include "game/screen.h"

struct MapScreen
{
    s32 x; /* of the part of the map that is shown, in 1/16 pixels */
    s32 y;
    s16 drawn_x; /* the map is drawn for this place, in pixels */
    s16 drawn_y;
    s32 menu_frame;  /* while the menu slides in, an entry every 4 frames */
    u16 pins[8];     /* bit 0: the area can be entered */
    u16 menu_count;  /* entries of MapMenu in use */
    u16 menu_first;  /* the first of the places it shows (MapMenuEntry.choice) */
    u16 menu_choice; /* the chosen entry */
    u16 mail_event;
    struct NewMail new_mail;
    u8 picture_moves:1;  /* the picture of the location slides in or out */
    u8 menu_cancelled:1; /* B was pressed while the menu moved */
    u8 unk_2C_2:6;
    u8 unk_2D[3];
    struct SpriteList sprites;
    ScreenFunc next_screen; /* NULL: the room */
    u8 unk_153C[4];
    u32 unk_1540;
    u32 unk_1544;
    u16 unk_1548;
    u16 unk_154A;
    u16 unk_154C;
    u16 unk_154E;
    u16 unk_1550;
    u16 unk_1552;
    u8 unk_1554[0xC];
    u32 unk_1560;
    u16 unk_1564;
    u16 unk_1566;
    u8 unk_1568[0x20];
    u16 unk_1588;
    u16 unk_158A;
    u16 unk_158C;
    u16 unk_158E;
    u8 unk_1590[0x10];
    u32 unk_15A0;
    u32 unk_15A4_0:7;
    u32 unk_15A4_7:25;
    u32 unk_15A8_0:7;
    u32 unk_15A8_7:25;
    u32 unk_15AC;
    u32 unk_15B0;
    u32 unk_15B4;
    u32 unk_15B8;
    s16 unk_15BC;
    u16 unk_15BE;
    u16 unk_15C0;
    u16 unk_15C2;
    u8 unk_15C4[2];
    u16 unk_15C6;
    u16 unk_15C8;
    u16 unk_15CA;
    u16 unk_15CC;
    u16 unk_15CE;
    u16 unk_15D0;
    u8 unk_15D2[0xE];
    u32 unk_15E0;
    u8 unk_15E4[0x1C];
    u16 unk_1600;
    u16 unk_1602;
    u8 unk_1604[0xC];
    u32 unk_1610;
    u8 unk_1614[0x18];
    u16 unk_162C;
    u16 unk_162E;
    u16 unk_1630;
    u8 unk_1632[0xE];
    u32 unk_1640;
    u32 unk_1644;
    u32 unk_1648;
    u32 unk_164C;
    s16 unk_1650;
    u8 unk_1652[0x126];
    u16 unk_1778;
    u16 unk_177A;
    u16 unk_177C;
    u8 unk_177E[4];
    u16 unk_1782;
    u16 unk_1784;
    u8 unk_1786[2];
    u8 unk_1788_0:1;
    u8 unk_1788_1:1;
    u8 unk_1788_2:6;
    u8 unk_1789[0x17];
    u16 unk_17A0;
    u16 unk_17A2;
    u16 unk_17A4;
    u16 unk_17A6;
    u8 unk_17A8[0x19C];
    u8 unk_1944_0:1;
    u8 unk_1944_1:7;
    u8 unk_1945[0xB];
    u16 unk_1950;
    u16 unk_1952;
    u32 unk_1954;
    u16 unk_1958;
    u8 unk_195A[2];
};
ASSERT_SIZE(MapScreen, 0x195C);

extern struct MapScreen MapScreen;

/* the pins of the areas, in the memory the day screen has its state in */
struct MapPin
{
    struct Sprite *sprite;
    u16 frame;
    u16 picture;
    u8 unk_8_0:1; /* set and not read */
};
extern struct MapPin MapPins[8] asm("NextScreen");

#endif
