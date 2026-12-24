#include "global.h"
#include "game/room.h"

/* the menus of the room screen, their texts in room_menu_texts; the cancel option after the last one has none */
const u8 room_menu_lengths[] = {2, 3, 4};
const u8 room_menu_options[][5] = {
    {ROOM_OPTION_SLEEP, ROOM_OPTION_TUTORIAL, ROOM_OPTION_CANCEL},
    {ROOM_OPTION_USE_PDA, ROOM_OPTION_SLEEP, ROOM_OPTION_TUTORIAL, ROOM_OPTION_CANCEL},
    {ROOM_OPTION_USE_PDA, ROOM_OPTION_SLEEP, ROOM_OPTION_TUTORIAL, ROOM_OPTION_TIMED_DUEL,
     ROOM_OPTION_CANCEL},
};
