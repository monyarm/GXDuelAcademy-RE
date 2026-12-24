#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

/* draws a card of a pack with its shadow behind it, scaled across */
void DrawPackCard(u16 x, u16 y, u16 card, u16 scale) {
    s32 left = x - (s32)((scale - 256) * 12) / scale;
    u16 tile;
    u16 shadow = card * 128 + 256;
    struct OamEntry *entry;

    entry = (struct OamEntry *)(OAM_BUFFER->count * 8 + (u32)OAM_BUFFER);
    AddScaledOamEntry((x + 4) | (y + 12) << 16, OBJ_32x32, shadow | 0x800, 256 << 16 | scale);
    entry->attribute_0 |= 0x2000;
    tile = card * 3 + 1;
    AddScaledOamEntry(left | y << 16, OBJ_64x64, tile << 12 | 0x802, 256 << 16 | scale);
}
