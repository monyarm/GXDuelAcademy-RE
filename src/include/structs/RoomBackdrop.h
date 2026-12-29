#ifndef ROOM_BACKDROP_H
#define ROOM_BACKDROP_H

#include "rooms.h"
/* the background of the room */
struct RoomBackdrop
{
    u16 scroll_x;
    u16 scroll_y;
    enum Room room; /* whose pictures are loaded */
    Period16 period;
};
ASSERT_SIZE(RoomBackdrop, 8);

extern struct RoomBackdrop RoomBackdrop;

#endif
