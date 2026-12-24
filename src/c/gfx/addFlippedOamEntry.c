#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

void AddFlippedOamEntry(u32 position, u16 shape, u16 tile, u16 flip) {
    ADD_OAM_ENTRY(0, flip, tile);
}
