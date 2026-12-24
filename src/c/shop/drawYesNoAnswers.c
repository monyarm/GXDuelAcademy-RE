#include "global.h"

/* the screen map of the two answers; the chosen one gets palette 1 */
void DrawYesNoAnswers(u16 chosen) {
    u16 *map = (u16 *)((u8 *)&VRAM + 0x1BC6);
    u16 tile = 0x214;
    s32 x, y;
    u32 palette = chosen == 0 ? 1 : 0;

    for (y = 0; y < 2; y++) {
        for (x = 0; x < 28; x++) *map++ = tile++ | palette << 12;
        map += 4;
    }
    tile = 0x24C;
    palette = chosen == 1 ? 1 : 0;
    for (y = 0; y < 6; y++) {
        for (x = 0; x < 28; x++) *map++ = tile++ | palette << 12;
        map += 4;
    }
}
