#include "global.h"
#include "structs/Sprite.h"

/* Covers a picture of `size` cells (width, height) at `position` with as few sprites as the hardware's shapes allow,
   the largest first; its tiles are in the 2D mapping.  `tile` is the first tile and the palette.  Returns the number of
   sprites; without `sprites` it only counts them. */
u32 CreateSprites(struct Sprite **sprites, u32 position, u32 size, u32 tile, enum SpriteFlag flags) {
    s32 count = 0;
    s32 x = LOW_HALF(position);
    s32 width = LOW_HALF(size);
    s32 height = HIGH_HALF(size);
    s32 first_tile = LOW_HALF(tile);
    s32 palette = HIGH_HALF(tile);
    s32 row_size = 3; /* the sprite's sides are 1 << size cells */
    s32 rows = height;
    s32 y = HIGH_HALF(position);

    while (rows > 0) {
        s32 column_size, columns, left, cells;

        while (rows < 1 << row_size) row_size--;
        column_size = 3;
        columns = width;
        left = x;
        while (columns > 0) {
            while (columns < 1 << column_size) column_size--;
            while (sprite_shapes[row_size * 4 + column_size] == 0xFFFF) {
                if (column_size > 1) column_size--;
                else if (row_size > 1) row_size--;
                else break;
            }
            if (sprites != NULL) {
                if (flags & SPRITE_8BPP)
                    *sprites = AllocateSprite(left, y, first_tile + (width - columns) + (height - rows) * 16);
                else
                    *sprites = AllocateSprite(left, y, first_tile + (width - columns) + (height - rows) * 32);
                (*sprites)->shape = sprite_shapes[row_size * 4 + column_size];
                (*sprites)->palette = palette;
                (*sprites)->flags |= flags;
                sprites++;
            }
            count++;
            cells = 1 << column_size;
            columns -= cells;
            left += cells * 8;
        }
        cells = 1 << row_size;
        rows -= cells;
        y += cells * 8;
    }
    return count;
}
