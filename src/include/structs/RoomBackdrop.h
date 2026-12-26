#ifndef ROOM_BACKDROP_H
#define ROOM_BACKDROP_H

/* the background of the room */
struct RoomBackdrop
{
    u16 scroll_x;
    u16 scroll_y;
    u16 room; /* whose pictures are loaded */
    u16 period;
};
ASSERT_SIZE(RoomBackdrop, 8);

extern struct RoomBackdrop RoomBackdrop;

#endif
