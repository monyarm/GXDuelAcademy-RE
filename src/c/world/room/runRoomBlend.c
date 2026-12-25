#include "global.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

u32 IsLayerVisible(u32);
void HideLayer(u16);
void SetRoomBlendPriorities(void);

/* over `frames` frames; 1 once it is over */
s32 RunRoomBlend(s32 frames) {
    s32 weight, i;

    frames = frames ? frames : 1;
    RoomState.wait_frames -= SAVE_ANIMATION_SPEED + 1;
    RoomState.wait_frames = RoomState.wait_frames < 0 ? 0 : RoomState.wait_frames;
    weight = Div(RoomState.wait_frames * 16, frames);
    REG_BLDALPHA = BLEND_WEIGHTS(BLEND_FULL - weight, weight);
    if (RoomState.wait_frames == 0) {
        REG_DISPCNT &= (u16) ~(DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ);
        REG_DISPCNT |= DISPCNT_BG3;
        for (i = 0; i < 2; i++) {
            if ((u16)IsLayerVisible((u16)i) == 1) {
                RoomState.counters[i] = 1;
                HideLayer(i);
            }
        }
        SetRoomBlendPriorities();
        return 1;
    }
    return 0;
}
