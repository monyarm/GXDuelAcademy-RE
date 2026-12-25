#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

void AddBlendedRotatedOamEntry(u32 position, u16 shape, u16 tile, u32 scale_rotation) {
    ADD_AFFINE_OAM_ENTRY(OBJ_ATTR0_BLEND, tile, OAM_TRANSFORM_LOCALS(scale_rotation),
                         SetOamAffineRotScale(OAM_BUFFER->affine_count, scale, angle));
}
