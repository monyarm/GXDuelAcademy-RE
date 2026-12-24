#include "global.h"
#include "structs/RoomState.h"
#include "structs/Sprite.h"
#include "structs/SysState.h"

u16 ShowDate(struct Sprite **sprites, s32 count, u32 *step, s32 *timer);

/* 1 when it is gone */
u16 ShowRoomDate(void) {
    u32 step = SysState.step_2;
    s32 timer = RoomState.wait_frames;
    u16 done = ShowDate((struct Sprite **)&RoomState.unk_24, (s16)RoomState.counters[0], &step, &timer);

    SysState.step_2 = step;
    RoomState.wait_frames = timer;
    return done;
}
