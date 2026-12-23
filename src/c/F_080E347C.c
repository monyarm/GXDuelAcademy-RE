#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

/* AddOamEntry with the flip bits of attribute 1 */
void F_080E347C(u32 position, u16 shape, u16 tile, u16 flip) {
    ADD_OAM_ENTRY(0, flip, tile);
}
