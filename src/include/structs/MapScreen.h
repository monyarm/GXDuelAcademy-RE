#ifndef MAP_SCREEN_H
#define MAP_SCREEN_H

#include "structs/LayerManager.h"
#include "structs/MapIcon.h"
#include "structs/MapLocationPicture.h"
#include "structs/PdaMail.h"
#include "structs/RoomDialog.h"
#include "structs/RoomMessage.h"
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
    u8 unused_2C_2:6;
    u8 unused_2D[3];
    struct SpriteList sprites;
    ScreenFunc next_screen; /* NULL: the room */
    u8 unused_153C[4];
    /* the screens share the work area from here on; the fields below overlap other globals */
    struct MapLocationPicture location_picture;
    u8 unused_1554[0xC];
    struct MapIcon character_icons[5]; /* the first 5 of MapCharacterIcons */
    /* MapIcon[5..6] overlap RoomBackdrop and EventWork.picker */
    u16 unk_1588;
    u16 unk_158A;
    u16 unk_158C;
    u16 unk_158E;
    u8 unk_1590[0x10];
    /* MapCursor.sprite/x/y/arrows overlap EventWork */
    u32 unk_15A0;
    u32 unk_15A4_0:7;
    u32 unk_15A4_7:25;
    u32 unk_15A8_0:7;
    u32 unk_15A8_7:25;
    u32 unk_15AC;
    u32 unk_15B0;
    u32 unk_15B4;
    u32 unk_15B8;
    s16 cursor_frame;
    u16 cursor_ways;
    /* MapCursor.next_areas..unk_32 and MapBand overlap RoomNpcs */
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
    /* MapAreaName and MapArrows overlap RoomNpcs */
    u32 unk_1610;
    u8 unk_1614[0x18];
    u16 unk_162C;
    u16 unk_162E;
    u16 unk_1630;
    u8 unused_1632[0xE];
    u32 unk_1640;
    u32 unk_1644;
    u32 unk_1648;
    u32 unk_164C;
    s16 unk_1650;
    u8 unk_1652[0x126];
    struct NpcSlide room_npc_slides[2];
    struct RoomDialog room_dialog;
    u8 unused_1948[8];
    struct RoomMessage room_message;
};
ASSERT_SIZE(MapScreen, 0x195C);

extern struct MapScreen MapScreen;

/* the pins of the areas, in the memory the day screen has its state in */
struct MapPin
{
    struct Sprite *sprite;
    u16 frame;
    u16 picture;
    u8 unused_8_0:1; /* set and not read */
};
extern struct MapPin MapPins[8];

#endif
