#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

/* fills a 20x20 area of a screen map with ascending tiles */
void F_080A4E40(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u16 *map = (u16 *)((u8 *)&VRAM + 0x7082);
    u16 tile = 1;
    u32 row, col;

    for (row = 0; row < 20; row++) {
        for (col = 0; col < 20; col++) *map++ = tile++;
        map += 32 - 20;
    }
    screen->unk_52 = 0;
    screen->unk_54 = 0;
    screen->unk_56 = 0;
}
