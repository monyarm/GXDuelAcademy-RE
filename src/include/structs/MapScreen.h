#ifndef MAP_SCREEN_H
#define MAP_SCREEN_H

#include "structs/EventWork.h"
#include "structs/LayerManager.h"
#include "structs/MapAreaName.h"
#include "structs/MapArrows.h"
#include "structs/MapBand.h"
#include "structs/MapCursor.h"
#include "structs/MapIcon.h"
#include "structs/MapLocationPicture.h"
#include "structs/PdaMail.h"
#include "structs/RoomBackdrop.h"
#include "structs/RoomDialog.h"
#include "structs/RoomMessage.h"
#include "structs/Sprite.h"
#include "game/screen.h"

/* The map screen and the room share the memory from +0x1588 to +0x17A0: their globals sit at these
   offsets from the start of MapScreen.work.  Each arm is one global's layout, with the unused gaps
   around it. */
union MapScreenWork
{
    /* RoomBackdrop at +0x1588; MapCharacterIcons[5..6] start here too */
    struct
    {
        struct RoomBackdrop backdrop;
        u8 unused_8[0x210];
    } room_backdrop;
    struct
    {
        struct MapIcon icons[2]; /* MapCharacterIcons[5..6], the last two of the seven */
        u8 unused_10[0x208];
    } extra_icons;
    /* EventWork at +0x1590: its picker is the first 0x20 bytes */
    struct
    {
        u8 unused_0[8];
        struct EventWork event;
        u8 unused_34[0x1E4];
    } event_work;
    /* MapCursor at +0x15A0 */
    struct
    {
        u8 unused_0[0x18];
        struct MapCursor cursor;
        u8 unused_4C[0x1CC];
    } map_cursor;
    /* RoomNpcs at +0x15C0: its manager, then its two slides */
    struct
    {
        u8 unused_0[0x38];
        struct RoomNpcs npcs;
    } room_npcs;
    /* MapBand at +0x15E0 */
    struct
    {
        u8 unused_0[0x58];
        struct MapBand band;
        u8 unused_7C[0x19C];
    } map_band;
    /* MapAreaName at +0x1610 */
    struct
    {
        u8 unused_0[0x88];
        struct MapAreaName area_name;
        u8 unused_AC[0x16C];
    } map_area_name;
    /* MapArrows at +0x1640 */
    struct
    {
        u8 unused_0[0xB8];
        struct MapArrows arrows;
        u8 unused_CC[0x14C];
    } map_arrows;
};
STATIC_ASSERT(sizeof(union MapScreenWork) == 0x218, MapScreenWork_has_another_size);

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
    struct MapIcon character_icons[5]; /* the first 5 of MapCharacterIcons; MapScreenWork.extra_icons has 5..6 */
    union MapScreenWork work; /* the shared memory from +0x1588 to +0x17A0 */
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
