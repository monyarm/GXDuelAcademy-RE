#include "global.h"
#include "game/text.h"

s32 F_08002DAC(u16 a0) {
    s32 row, column;
    u16 *map = (u16 *)&VRAM + 0xE00;
    u16 tile = 0x21E;
    s32 value = F_080DD924(a0);

    if (value == -1) return 0;
    InitTextCanvas(14, 2);
    DrawStatTexts(value);
    CopyTextToBg((u8 *)&VRAM + 0x83C0, 0);
    for (row = 0; row <= 1; row++) {
        for (column = 0; column <= 13; column++) map[column] = tile++;
        map += 32;
    }
}
