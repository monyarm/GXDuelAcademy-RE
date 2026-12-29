#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

/* `position`: y << 16 | x; it does not check for room */
void AddOamEntry(u32 position, enum ObjShape shape, u16 tile) {
    u16 x = position;
    u16 y = position >> 16;
    u16 shape_0 = shape & 0xFF00;
    u16 shape_1 = shape << 8 & 0xFE00;
    struct OamEntry *entry = (struct OamEntry *)(OAM_BUFFER->count * 8 + (u32)OAM_BUFFER);

    entry->attribute_0 = shape_0 | (y & 0xFF);
    entry->attribute_1 = shape_1 | (x & 0x1FF);
    entry->attribute_2 = tile;
    OAM_BUFFER->count++;
}
