#include "global.h"

void AddRotatedOamEntry8bpp(u32 position, u16 shape, u32 tile, u32 scale_rotation);
void AddOamEntry8bpp(u32 position, u16 shape, u16 tile);

/* the four packs lie in two rows of two, 16 x 12 tiles each, from row 8 on */
#define PACK_TILE(place, row) \
    OBJ_TILE((((place) & 1) * 16 + (u16)((place) / 2 * 12) * 32 + (8 + (row)) * 32) / 2, 2, 0)

/* one of the two sprites of the art, from tile row `row` on; `down`: how far it moves down as the art shrinks,
   in 1/200 of a pixel per percent */
#define DRAW_PACK_PART(shape, row, down)                                               \
    if (percent != 100) {                                                              \
        part_x = left + (100 - percent) * -12 / 200;                                   \
        part_y = top + (100 - percent) * (down) / 200;                                 \
        AddRotatedOamEntry8bpp(POSITION(part_x, part_y), shape, PACK_TILE(place, row), \
                               SCALE_ROTATION(100 * 256 / percent, 0));                \
    } else AddOamEntry8bpp(POSITION(left, top), shape, PACK_TILE(place, row))

/* the art of the pack loaded in `place` (64x88) at `percent` of its size */
void DrawPackArt(u16 x, u16 y, u16 place, u16 percent) {
    s32 left = x - 26;
    s32 top = y - 44;
    s32 part_x, part_y;

    DRAW_PACK_PART(OBJ_64x64, 0, 24);
    top += percent * 64 / 100;
    DRAW_PACK_PART(OBJ_64x32, 8, 56);
}
