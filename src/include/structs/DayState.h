#ifndef DAY_STATE_H
#define DAY_STATE_H

#include "game/screen.h"

/* The state of the day screen, cleared when a part of the day starts (StartPartOfDay). NextScreen is its
   first field; the map and the room use the same memory for theirs. */
struct DayState
{
    ScreenFunc next_screen;
    u16 unk_4;
    s16 choice; /* of the day's menu */
    u8 sprites[0x20];
    u16 character_events[36]; /* the story event a character waits with (PlaceStoryEvent), or 0 */
};

extern struct DayState DayState asm("NextScreen");

#endif
