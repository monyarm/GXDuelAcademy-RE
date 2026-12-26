#include "global.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"

extern const u16 table_17D6F8C[];
u16 SlideRoomNpc(s32 index);

/* moves a character of the room to another place; the script goes on at once or when they are there */
s32 EventNpcMove(const u16 *args) {
    s32 wait = args[0] >> 15;
    s32 place = HIGH_BYTE(args[0]) & 0x7F;
    u32 character = args[0] & 0xFF;
    u16 frames = args[1];
    u16 done = 0;
    u32 i;

    if (!RoomState.command_started) {
        done = 1;
        for (i = 0; i <= 1; i++) {
            if (RoomNpcs.manager.layers[i].character == character) {
                RoomNpcs.slides[i].frames_left = frames;
                RoomNpcs.slides[i].frames = frames;
                RoomNpcs.slides[i].from_x = RoomNpcs.slides[i].x;
                RoomNpcs.slides[i].from_y = RoomNpcs.slides[i].y;
                RoomNpcs.slides[i].to_x = table_17D6F8C[place];
                RoomNpcs.slides[i].to_y = 88;
                if (!wait) {
                    RoomNpcs.slides[i].moving = 1;
                } else {
                    RoomNpcs.slides[i].moving = 0;
                    done = 0;
                }
            }
        }
        if (done == 1) return 1;
        RoomState.command_started = 1;
    }
    for (i = 0; i <= 1; i++)
        if (RoomNpcs.manager.layers[i].character == character) done = SlideRoomNpc(i);
    return done;
}
