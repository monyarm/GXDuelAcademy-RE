#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

void AddScaledOamEntry(u32 position, u16 shape, u32 tile_attribute, u32 scale) {
    u16 tile = tile_attribute;
    ADD_AFFINE_OAM_ENTRY(0, tile, OAM_SHAPE_LOCALS; u16 scale_x = scale;
                         u16 scale_y = HIGH_HALF(scale),
                         SetOamScale(OAM_BUFFER->affine_count, scale_x, scale_y));
}
