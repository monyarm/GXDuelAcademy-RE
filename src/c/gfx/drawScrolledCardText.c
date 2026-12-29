#include "global.h"

void AddOamEntry(u32 position, enum ObjShape shape, u16 tile);

void DrawScrolledCardText(s32 scroll) {
    s32 y = 16 - scroll % 8;
    s32 tile = scroll / 8 * 16;

    tile += 2;

    for (; y <= 143; y += 8, tile += 16) {
        AddOamEntry(POSITION(112, y), OBJ_32x8, tile + 0x800);
        AddOamEntry(POSITION(144, y), OBJ_32x8, tile + 0x804);
        AddOamEntry(POSITION(176, y), OBJ_32x8, tile + 0x808);
        AddOamEntry(POSITION(208, y), OBJ_32x8, tile + 0x80C);
    }
}
