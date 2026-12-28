#ifndef ROOM_MESSAGE_H
#define ROOM_MESSAGE_H

#include "game/message.h"

/* the message of an event (game/message.h) */
struct RoomMessage
{
    enum MessageStep step;
    s16 timer;
    const char *text;
    u16 text_size;
    u8 unused_A[2];
};
ASSERT_SIZE(RoomMessage, 0xC);

extern struct RoomMessage RoomMessage;

#endif
