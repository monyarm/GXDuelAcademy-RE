#include "global.h"

void AddOamEntry(u32 position, u32 shape, u16 tile);

void DrawScrolledCardText(s32 scroll) {
    s32 y = 16 - scroll % 8;
    s32 tile = scroll / 8 * 16;

    tile += 2;

    for (; y <= 143; y += 8, tile += 16) {
        AddOamEntry(112 | y << 16, 0x4040, tile + 0x800);
        AddOamEntry(144 | y << 16, 0x4040, tile + 0x804);
        AddOamEntry(176 | y << 16, 0x4040, tile + 0x808);
        AddOamEntry(208 | y << 16, 0x4040, tile + 0x80C);
    }
}
