#include "global.h"
#include "game/text.h"

void DrawCardDetailStats(u16 a0, u16 a1) {
    u16 *map = (u16 *)&VRAM + 0xE00;
    u16 tile = 0x21E;
    s32 row, column;

    InitTextCanvas(14, 2);
    DrawAtkDef(a0, a1);
    CopyTextToBg((u8 *)&VRAM + 0x83C0, 0);
    for (row = 0; row <= 1; row++) {
        for (column = 0; column <= 13; column++) map[column] = tile++;
        map += 32;
    }
}
