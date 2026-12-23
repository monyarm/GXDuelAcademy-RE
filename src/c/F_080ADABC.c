#include "global.h"
#include "game/gfx.h"

/* draws the box of four menu entries, 3 * `width` pixels an entry */
void F_080ADABC(u16 width) {
    s32 pitch = width * 3;
    s32 x = pitch * 3 + 24;
    s32 y = 64;
    s32 i;

    AddOamEntry((pitch * 3 + 48) | y << 16, 0x8040, 0x442B);
    for (i = 3; i >= 0; i--) {
        AddOamEntry(x | 68 << 16, 0x8080, (i * 3 + 160) | 0x3400);
        AddOamEntry((x + 16) | 68 << 16, 0x8040, (i * 3 + 162) | 0x3400);
        AddOamEntry(x | y << 16, 0x8080, 0x4421);
        AddOamEntry((x + 16) | y << 16, 0x8040, 0x4421);
        x -= pitch;
    }
    AddOamEntry(y << 16 | 16, 0x8040, 0x4420);
}
