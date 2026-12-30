#ifndef GAME_DRAW_PIECES_H
#define GAME_DRAW_PIECES_H

#include "video.h"
#include "game/debug.h"
#include "game/objanime.h"
#include "strings/debug_strings.h"
#include "structs/ObjAnime.h"

/* What the functions share that draw the pieces of an ObjAnime's frame, one OBJ each. They have the locals
   obj, piece, flags, priority, left, top, attribute_0, attribute_2 (without tile), attributes and tile. */

void AddOamEntryAttributes(const u16 *attributes);
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

/* an enum ObjShape as the attributes of a piece have it */
#define PIECE_FORM(form) ((form) >> 10 | ((form) & PIECE_SIZE))

/* width, height: the size of the piece in tiles */
#define GET_PIECE_SIZE(line)                                  \
    switch (piece->attributes & (PIECE_SHAPE | PIECE_SIZE)) { \
        case PIECE_FORM(OBJ_8x8):                             \
            width = 1;                                        \
            height = 1;                                       \
            break;                                            \
        case PIECE_FORM(OBJ_16x16):                           \
            width = 2;                                        \
            height = 2;                                       \
            break;                                            \
        case PIECE_FORM(OBJ_32x32):                           \
            width = 4;                                        \
            height = 4;                                       \
            break;                                            \
        case PIECE_FORM(OBJ_64x64):                           \
            width = 8;                                        \
            height = 8;                                       \
            break;                                            \
        case PIECE_FORM(OBJ_16x8):                            \
            width = 2;                                        \
            height = 1;                                       \
            break;                                            \
        case PIECE_FORM(OBJ_32x8):                            \
            width = 4;                                        \
            height = 1;                                       \
            break;                                            \
        case PIECE_FORM(OBJ_32x16):                           \
            width = 4;                                        \
            height = 2;                                       \
            break;                                            \
        case PIECE_FORM(OBJ_64x32):                           \
            width = 8;                                        \
            height = 4;                                       \
            break;                                            \
        case PIECE_FORM(OBJ_8x16):                            \
            width = 1;                                        \
            height = 2;                                       \
            break;                                            \
        case PIECE_FORM(OBJ_8x32):                            \
            width = 1;                                        \
            height = 4;                                       \
            break;                                            \
        case PIECE_FORM(OBJ_16x32):                           \
            width = 2;                                        \
            height = 4;                                       \
            break;                                            \
        case PIECE_FORM(OBJ_32x64):                           \
            width = 4;                                        \
            height = 8;                                       \
            break;                                            \
        default:                                              \
            AgbAssert(str_system_s_opdobj_c, line, str_0, 1); \
    }

#define SET_PIECE_PALETTE() \
    if (obj->piece_palettes) attribute_2 = OBJ_ATTR2_PRIO(priority) | (piece->attributes & PIECE_PALETTE) << 4

/* copies the piece's tiles to VRAM at `tile`; size: their number */
#define LOAD_PIECE_TILES()                                                                           \
    if (obj->color_256) width *= 2;                                                                  \
    size = width * height;                                                                           \
    copied += size;                                                                                  \
    SET_PIECE_PALETTE();                                                                             \
    if (!obj->tiles_2d) {                                                                            \
        LoadDataInWordChuncks((u8 *)&OBJ_VRAM + tile * TILE_BYTES, tiles + piece->tile * TILE_BYTES, \
                              size * TILE_BYTES);                                                    \
    } else {                                                                                         \
        const u8 *from = tiles + piece->tile * TILE_BYTES;                                           \
        u8 *to = (u8 *)&OBJ_VRAM + tile * TILE_BYTES;                                                \
        s32 row;                                                                                     \
        for (row = 0; row < height; row++) {                                                         \
            LoadDataInWordChuncks(to, from, width * TILE_BYTES);                                     \
            from += width * TILE_BYTES;                                                              \
            to += 32 * TILE_BYTES;                                                                   \
        }                                                                                            \
    }

/* `tile` behind the tiles of the piece */
#define SKIP_PIECE_TILES()            \
    if (!obj->tiles_2d) tile += size; \
    else tile += width

#define TILE_BYTES 32

/* flips: OBJ_ATTR1_FLIP bits, or the number of the matrix; mode: OBJ_ATTR0_AFF bits or 0 */
#define ADD_PIECE(at_x, at_y, mode, flips)                                                                  \
    attributes[0] = (piece->attributes & PIECE_SHAPE) << 10 | attribute_0 | (mode) |                        \
                    (((at_y) + top) & OBJ_ATTR0_Y_MASK);                                                    \
    attributes[1] = (piece->attributes & PIECE_SIZE) << 8 | (flips) | (((at_x) + left) & OBJ_ATTR1_X_MASK); \
    attributes[2] = attribute_2 | tile;                                                                     \
    AddOamEntryAttributes(attributes)

#define PIECE_FLIPS() (((flags & PIECE_FLIP) ^ (piece->attributes & PIECE_FLIP)) << OBJ_ATTR1_FLIP_SHIFT)

#endif
