#include "global.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

u32 F_080019CC(u32);
void F_08001990(u16);
void F_080A2DF0(void);

/* one frame of a blend that lasts `frames` frames; 1 once it is over */
s32 F_080A2E58(s32 frames) {
    s32 weight, i;

    frames = frames ? frames : 1;
    RoomState.wait_frames -= SAVE_ANIMATION_SPEED + 1;
    RoomState.wait_frames = RoomState.wait_frames < 0 ? 0 : RoomState.wait_frames;
    weight = Div(RoomState.wait_frames * 16, frames);
    REG_BLDALPHA = (u8)(16 - weight) | (u8)weight << 8;
    if (RoomState.wait_frames == 0) {
        REG_DISPCNT &= 0xE0FF;
        REG_DISPCNT |= DISPCNT_BG3;
        for (i = 0; i < 2; i++) {
            if ((u16)F_080019CC((u16)i) == 1) {
                RoomState.counters[i] = 1;
                F_08001990(i);
            }
        }
        F_080A2DF0();
        return 1;
    }
    return 0;
}
