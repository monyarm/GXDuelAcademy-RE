#include "global.h"
#include "structs/SaveData.h"
#include "structs/RoomState.h"

/* fades between two pictures of the room; done when RoomState.wait_frames is 0 */
u32 F_080A2F04(s32 total) {
    s32 level;

    total = total == 0 ? 1 : total;
    REG_DISPCNT &= 0xE0FF;
    REG_DISPCNT |= 0x1D00;
    RoomState.wait_frames -= SAVE_ANIMATION_SPEED + 1;
    RoomState.wait_frames = RoomState.wait_frames < 0 ? 0 : RoomState.wait_frames;
    level = Div(RoomState.wait_frames * 16, total);
    REG_BLDALPHA = (u8)level | (u8)(16 - level) << 8;
}
