#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

void AddRotatedOamEntry8bpp(u32 position, u16 shape, u16 tile, u32 scale_rotation) {
    ADD_AFFINE_OAM_ENTRY(OBJ_ATTR0_8BPP, (tile & 0xC00) | (tile & 0x1FF) << 1,
                         OAM_TRANSFORM_LOCALS(scale_rotation),
                         SetOamAffineRotScale(OAM_BUFFER->affine_count, scale, angle));
}
