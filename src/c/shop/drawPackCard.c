#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

/* with its shadow behind it, scaled across */
void DrawPackCard(u16 x, u16 y, u16 card, u16 scale) {
    s32 left = x - (s32)((scale - 256) * 12) / scale;
    u16 tile;
    u16 shadow = card * 128 + 256;
    struct OamEntry *entry;

    entry = (struct OamEntry *)(OAM_BUFFER->count * 8 + (u32)OAM_BUFFER);
    AddScaledOamEntry(POSITION(x + 4, y + 12), OBJ_32x32, shadow | 0x800, HALVES(scale, 256));
    entry->attribute_0 |= 0x2000;
    tile = card * 3 + 1;
    AddScaledOamEntry(POSITION(left, y), OBJ_64x64, tile << 12 | 0x802, HALVES(scale, 256));
}
