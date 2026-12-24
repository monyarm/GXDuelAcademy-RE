#ifndef GAME_POINTING_HAND_H
#define GAME_POINTING_HAND_H

#include "game/gfx.h"
#include "structs/PointingHand.h"

extern const u8 sprites_field_hands[];
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* where the tiles of layout 0's hand are, which are loaded in turns in two blocks */
#define POINTING_HAND_TILE() (!PointingHandLayout0.block ? 14 : 142)

/* loads a picture of layout 0's hand; width and height in tiles */
#define LOAD_POINTING_HAND(obj_shape, offset, width, height)                                           \
    PointingHandLayout0.shape = obj_shape;                                                             \
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(POINTING_HAND_TILE()), sprites_field_hands + offset, width, \
                          height, 16)

#endif
