#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

/* the tile and the shape share a word; the other two are the matrix (SetOamMatrix) */
void AddTransformedOamEntry(u32 position, u32 tile_shape, u32 pa_pb, u32 pc_pd) {
    ADD_AFFINE_OAM_ENTRY(0, tile, u16 tile = HIGH_HALF(tile_shape); u16 shape = tile_shape;
                         OAM_SHAPE_LOCALS, SetOamMatrix(OAM_BUFFER->affine_count, pa_pb, pc_pd));
}
