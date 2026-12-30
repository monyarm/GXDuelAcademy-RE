#include "global.h"
#include "structs/ObjAnime.h"
#include "structs/SpriteLayout.h"
#include "game/draw_pieces.h"
#include "game/gfx.h"
#include "structs/SysState.h"

extern const u16 sine_table[];

#define SINE(angle)   sine_table[(angle) & 127]
#define COSINE(angle) sine_table[((angle) + 32) & 127]

/* turned_x, turned_y: the place of the piece from the middle of the sprite, scaled and turned.
   The turned place is not divided by 256, the unit of the sine table. */
#define TURN_PIECE()                                          \
    x = Div((piece->x + width * 4) * 256, scale);             \
    y = Div((piece->y + height * 4) * 256, scale);            \
    if (rotation == 0) {                                      \
        turned_x = x;                                         \
        turned_y = y;                                         \
    } else {                                                  \
        turned_x = x * COSINE(rotation) - y * SINE(rotation); \
        turned_y = x * SINE(rotation) - y * COSINE(rotation); \
    }                                                         \
    if (flags & OBJ_ANIME_FLIP_X) turned_x = -turned_x;       \
    if (flags & OBJ_ANIME_FLIP_Y) turned_y = -turned_y

/* ObjAnimeDraw with the sprite scaled and turned; scale_rotation: SCALE_ROTATION. Draws nothing, and returns nothing
   defined, for scale 0 or when all matrices are in use. */
u16 DrawAffineSprite(struct ObjAnime *obj, u32 position, u8 flags, u8 priority, u32 scale_rotation) {
    u16 attributes[4];
    s32 i;
    s32 count = obj->pattern->count;
    s32 left = LOW_HALF(position), top = HIGH_HALF(position);
    u16 attribute_0 = (obj->color_256 ? OBJ_ATTR0_8BPP : 0) |
                      (flags & OBJ_ANIME_MOSAIC ? OBJ_ATTR0_MOSAIC : 0) | obj->obj_mode << 10;
    const struct SpritePiece *piece;
    u16 attribute_2 = OBJ_ATTR2_PRIO(priority) | OBJ_ATTR2_PALBANK(obj->palette);
    u32 used = OAM_BUFFER->affine_count;
    u16 matrix = used;
    u16 scale = HIGH_HALF(scale_rotation), rotation = scale_rotation;
    u16 mode;

    if (matrix == OAM_AFFINE_MATRICES) return;
    if (scale == 0) return;
    OAM_BUFFER->affine_count = used + 1;
    SetOamAffineRotScale(matrix, scale, rotation);
    mode = ((scale <= 255) | ((rotation & 31) == 0)) ? OBJ_ATTR0_AFF_DBL : OBJ_ATTR0_AFF;
    if (!obj->preloaded) {
        const u8 *tiles = (const u8 *)obj->layout + obj->layout->tiles + 4;
        u16 tile = obj->tile;
        u16 copied = 0;

        piece = obj->pattern->pieces;
        for (i = 0; i < count; i++, piece++) {
            s32 size;
            u8 width;
            s32 height;
            s32 x, y, turned_x, turned_y;

            GET_PIECE_SIZE(491);
            LOAD_PIECE_TILES();
            TURN_PIECE();
            if (mode == OBJ_ATTR0_AFF_DBL) {
                turned_x -= width * 8;
                turned_y -= height * 8;
            } else {
                turned_x -= width * 4;
                turned_y -= height * 4;
            }
            ADD_PIECE(turned_x, turned_y, mode,
                      ((piece->attributes & PIECE_FLIP) ^ (matrix & 31)) << OBJ_ATTR1_AFF_ID_SHIFT);
            SKIP_PIECE_TILES();
        }
        return copied;
    }
    piece = obj->pattern->pieces;
    piece += count - 1;
    for (i = 0; i < count; i++, piece--) {
        s32 column = LOW_BYTE(piece->tile);
        u16 tile = obj->tile + (column + HIGH_BYTE(piece->tile) * 32);
        u8 width;
        s32 height;
        s32 x, y, turned_x, turned_y;

        GET_PIECE_SIZE(607);
        TURN_PIECE();
        if (mode == OBJ_ATTR0_AFF_DBL) {
            turned_x -= width * 8;
            turned_y -= height * 8;
        } else {
            x = width * 4;
            turned_x -= x;
            turned_y -= height * 4;
        }
        if (obj->color_256) tile += column;
        SET_PIECE_PALETTE();
        /* without the mode and the matrix: the piece itself is neither scaled nor turned */
        ADD_PIECE(turned_x, turned_y, 0, PIECE_FLIPS());
    }
    return 0;
}
