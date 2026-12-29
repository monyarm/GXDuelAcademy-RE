#ifndef GAME_NEGATED_MARK_H
#define GAME_NEGATED_MARK_H

#include "structs/DuelCard.h"
/* the sign on the card under the cursor when it is negated (DrawNegatedMarkLayout0..2) */

#include "game/duel.h"
#include "game/duel_tiles.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* the function returns when there is no face-up card on the field at the place */
#define RETURN_WITHOUT_FACE_UP_CARD(zone, location) \
    if ((zone) > ZONE_FIELD) return;                \
    if ((location) == LOCATION_NONE) return;        \
    if (!LOCATION_CARD(location).face_up) return

/* its left half, and the right one that is the same turned around */
#define LOAD_NEGATED_MARK(tiles) \
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(DUEL_TILE_NEGATED_MARK), tiles, 2, 4, 16)
#define DRAW_NEGATED_MARK(left, right, y)                                              \
    AddOamEntry(POSITION(left, y), OBJ_16x32, OBJ_TILE(DUEL_TILE_NEGATED_MARK, 1, 0)); \
    AddOamEntry(POSITION(right, y), OBJ_16x32 | OBJ_FLIP_X | OBJ_FLIP_Y,               \
                OBJ_TILE(DUEL_TILE_NEGATED_MARK, 1, 0))

#endif
