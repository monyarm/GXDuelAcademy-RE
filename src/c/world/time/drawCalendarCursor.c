#include "global.h"

void AddBlendedOamEntry(u32 position, u32 size, u32 tile);

void DrawCalendarCursor(s32 column, s32 row) {
    s32 x = column * 13 + 14;
    s32 y = row * 19;

    AddBlendedOamEntry(x | (y + 38) << 16, 0x40, 0xA682);
    AddBlendedOamEntry(x | (y + 54) << 16, 0x4000, 0xA6C2);
}
