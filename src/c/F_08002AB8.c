#include "global.h"
#include "game/text.h"

void F_08002AB8(u16 a0) {
    u16 *map = (u16 *)&VRAM + 0xC20;
    u16 tile = 0x202;
    s32 row, column;

    InitTextCanvas(14, 2);
    F_080026DC(a0);
    CopyTextToBg((u8 *)&VRAM + 0x8040, 0);
    for (row = 0; row <= 1; row++) {
        for (column = 0; column <= 13; column++) map[column] = tile++;
        map += 32;
    }
}
