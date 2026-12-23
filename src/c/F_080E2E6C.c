#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

/* AddOamEntry, semi-transparent */
void F_080E2E6C(u32 position, u16 shape, u16 tile) {
    ADD_OAM_ENTRY(OBJ_ATTR0_BLEND, 0, tile);
}
