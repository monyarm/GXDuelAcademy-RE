#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

/* AddOamEntry with 256 colors, semi-transparent */
void AddBlendedOamEntry8bpp(u32 position, u16 shape, u16 tile) {
    ADD_OAM_ENTRY(OBJ_ATTR0_8BPP | OBJ_ATTR0_BLEND, 0, (tile & 0xC00) | (tile & 0x1FF) << 1);
}
