#ifndef DAY_STATE_H
#define DAY_STATE_H

#include "game/screen.h"
#include "structs/Unk1DC.h"

/* The state of the day screen, cleared when a part of the day starts (StartPartOfDay). NextScreen is its
   first field; the map and the room use the same memory for theirs. */
struct DayState
{
    ScreenFunc next_screen;
    u16 sprite_count;
    s16 timer;                         /* of ShowDate */
    struct ObjWindowPiece *sprites[8]; /* the date */
    u16 character_events[36];          /* the story event a character waits with (PlaceStoryEvent), or 0 */
};

extern struct DayState DayState asm("NextScreen");

#endif
