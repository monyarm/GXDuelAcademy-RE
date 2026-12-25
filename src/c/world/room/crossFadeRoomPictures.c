#include "global.h"
#include "structs/SaveData.h"
#include "structs/RoomState.h"

/* done when RoomState.wait_frames is 0 */
u32 CrossFadeRoomPictures(s32 total) {
    s32 level;

    total = total == 0 ? 1 : total;
    REG_DISPCNT &= (u16) ~(DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ);
    REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ;
    RoomState.wait_frames -= SAVE_ANIMATION_SPEED + 1;
    RoomState.wait_frames = RoomState.wait_frames < 0 ? 0 : RoomState.wait_frames;
    level = Div(RoomState.wait_frames * 16, total);
    REG_BLDALPHA = BLEND_WEIGHTS(level, BLEND_FULL - level);
}
