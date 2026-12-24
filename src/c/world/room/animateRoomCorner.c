#include "global.h"
#include "game/clamp.h"
#include "structs/RoomState.h"

void AnimateRoomCorner(void) {
    u16 *map = (u16 *)((u8 *)&VRAM + 0xE036);
    u16 frame = Mod(Div(RoomState.unk_8, 20), 6);
    u16 tile;
    u32 x, y;

    frame = CLAMP(frame, 0, 2);
    tile = frame * 9 + 265;
    if ((*map & 0x3FF) != tile) {
        for (y = 0; y < 3; y++) {
            for (x = 0; x < 3; x++) {
                *map = tile | 0xD000;
                map++;
                tile++;
            }
            map += 29;
        }
    }
}
