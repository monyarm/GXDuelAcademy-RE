#include "global.h"
#include "structs/SysState.h"

/* AddOamEntry for an 8bpp sprite, with further bits of the second attribute */
void AddOamEntry8bppEx(u32 position, u16 shape, u16 tile, u16 more) {
    u16 x = position;
    u16 y = SCREEN_Y(position);
    u16 shape_bits = shape & 0xFF00;
    u16 size_bits = (shape << 8) & 0xFE00;
    u16 *entry;

    if (OAM_BUFFER->count == OAM_ENTRIES) return;
    entry = (u16 *)(OAM_BUFFER->count * 8 + (u32)OAM_BUFFER->entries);
    entry[0] = shape_bits | OBJ_Y(y) | OBJ_ATTR0_8BPP;
    entry[1] = OBJ_X(x) | size_bits | more;
    entry[2] = (tile & 0xC00) | (tile & 0x1FF) * 2;
    OAM_BUFFER->count++;
}
