#include "global.h"
#include "structs/ObjAnime.h"
#include "structs/SpriteLayout.h"
#include "game/draw_pieces.h"

u16 ObjAnimeDrawFlipped(struct ObjAnime *obj, u32 position, u8 flags, u8 priority) {
    u16 attributes[4];
    s32 i;
    s32 count = obj->pattern->count;
    s32 left = LOW_HALF(position), top = HIGH_HALF(position);
    u16 attribute_0 = (obj->color_256 ? OBJ_ATTR0_8BPP : 0) | obj->obj_mode << 10;
    const struct SpritePiece *piece;
    u16 attribute_2 = OBJ_ATTR2_PRIO(priority) | OBJ_ATTR2_PALBANK(obj->palette);

    if (!obj->preloaded) {
        const u8 *tiles = (const u8 *)obj->layout + obj->layout->tiles + 4;
        u16 tile = obj->tile;
        u16 copied = 0;

        piece = obj->pattern->pieces;
        piece += count - 1;
        for (i = 0; i < count; i++, piece--) {
            s32 size;
            u8 width;
            s32 height;
            s32 x, y;

            GET_PIECE_SIZE(718);
            LOAD_PIECE_TILES();
            x = piece->x;
            y = piece->y;
            if (flags & OBJ_ANIME_FLIP_X) x = -(x + width * 8);
            if (flags & OBJ_ANIME_FLIP_Y) y = -(y + height * 8);
            ADD_PIECE(x, y, 0, PIECE_FLIPS());
            SKIP_PIECE_TILES();
        }
        return copied;
    }
    piece = obj->pattern->pieces;
    piece += count - 1;
    for (i = 0; i < count; i++, piece--) {
        s32 x = piece->x, y = piece->y;
        s32 column = LOW_BYTE(piece->tile);
        u16 tile = obj->tile + (column + HIGH_BYTE(piece->tile) * 32);
        u8 width, height;

        GET_PIECE_SIZE(810);
        if (flags & OBJ_ANIME_FLIP_X) x = -(piece->x + width * 8);
        if (flags & OBJ_ANIME_FLIP_Y) y = -(piece->y + height * 8);
        if (obj->color_256) tile += column;
        SET_PIECE_PALETTE();
        ADD_PIECE(x, y, 0, PIECE_FLIPS());
    }
    return 0;
}
