#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

void AddBlendedRotatedOamEntry8bpp(u32 position, u16 shape, u16 tile, u32 scale_rotation) {
    ADD_AFFINE_OAM_ENTRY(OBJ_ATTR0_BLEND | OBJ_ATTR0_8BPP, tile * 2, OAM_TRANSFORM_LOCALS(scale_rotation),
                         SetOamAffineRotScale(OAM_BUFFER->affine_count, scale, angle));
}
