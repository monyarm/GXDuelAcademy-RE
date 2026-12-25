#include "global.h"
#include "structs/SysState.h"

/* `shape` has the high byte of the first attribute and below it that of the second */
void AddShapedOamEntry(s16 x, s16 y, u16 shape, u16 tile) {
    u16 first = shape & 0xFF00;
    u16 second = shape << 8 & 0xFE00;
    u16 *entry;

    if (OAM_BUFFER->count == OAM_ENTRIES) return;
    entry = (u16 *)(OAM_BUFFER->count * 8 + (u32)OAM_BUFFER);
    entry[0] = first | y & 255;
    entry[1] = x & 511 | second;
    entry[2] = tile;
    OAM_BUFFER->count++;
}
