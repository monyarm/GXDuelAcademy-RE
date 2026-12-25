#ifndef GAME_POINTING_HAND_H
#define GAME_POINTING_HAND_H

#include "game/gfx.h"
#include "structs/PointingHand.h"

extern const u8 sprites_field_hands[];
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* the hand at the cursor, and the one that moves a card */
#define POINTER_TILE    14
#define FIELD_HAND_TILE 142

/* where the tiles of layout 0's hand are, which are loaded in turns in two blocks */
#define POINTING_HAND_TILE() (!PointingHandLayout0.block ? POINTER_TILE : FIELD_HAND_TILE)

/* the hand of layouts 1 and 2: open or closed (`kind`), each with a row of pictures 4 x 4 tiles large */
#define LOAD_FIELD_HAND(sheet, kind, frame)                                                                \
    switch (kind) {                                                                                        \
        case 0:                                                                                            \
            CopyTilesToObjColumns(OBJ_TILE_ADDRESS(FIELD_HAND_TILE), sheet + 0x1000 + frame * (4 * 32), 4, \
                                  4, 16);                                                                  \
            break;                                                                                         \
        case 1:                                                                                            \
            CopyTilesToObjColumns(OBJ_TILE_ADDRESS(FIELD_HAND_TILE), sheet + 0x1800 + frame * (4 * 32), 4, \
                                  4, 16);                                                                  \
            break;                                                                                         \
    }

/* loads a picture of layout 0's hand; width and height in tiles */
#define LOAD_POINTING_HAND(obj_shape, offset, width, height)                                           \
    PointingHandLayout0.shape = obj_shape;                                                             \
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(POINTING_HAND_TILE()), sprites_field_hands + offset, width, \
                          height, 16)

#endif
