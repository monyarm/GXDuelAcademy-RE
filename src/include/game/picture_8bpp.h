#ifndef GAME_PICTURE_8BPP_H
#define GAME_PICTURE_8BPP_H

/* A picture of 256 colors: {u16 colors, u16 pad[3], colors, u16 tiles, u16 pad[3], tiles, u16 cells, u16 pad[3], cells},
   a cell being {u8 column, u8 row, u16 map entry}.

   The functions below put its first cell at `place` of the map in `screen_block`, its tiles from `tile` of `char_block`
   on, and return its number of tiles. */
u32 LoadPicture8bpp(u16 place, u16 color, u16 tile, const u8 *picture, u8 char_block, u8 screen_block);
/* in the next V-blank */
u32 SwapInPicture8bpp(u16 place, u32 color, u16 tile, const u8 *picture, u8 char_block, u8 screen_block);
/* one taller than the screen: the rows from the 19th on go on the map at 0xF000 */
u32 SwapInTallPicture8bpp(u16 place, u32 color, u16 tile, const u8 *picture, u8 char_block, u8 screen_block);

/* a cell's place holds the column in the low byte and the row in the high one; its map entry a tile and flips */
#define CELL_COLUMN(at)      ((at) & 63)
#define CELL_ROW(at)         ((at) & 0xFF00)
#define CELL_ROW_OFFSET(row) ((row) >> 3) /* 32 map entries each */
#define CELL_TILE(entry)     ((entry) & 0xFFF)
/* the count of CpuSet and CpuFastSet */
#define CPU_SET_COUNT(count) ((count) & 0x1FFFFF)

/* the bodies share their locals */
#define PICTURE_8BPP_LOCALS(tile_type, out_type)                                   \
    u8 *tile_block = BG_TILE_ADDRESS(char_block & 3, 0);                           \
    u8 *map_out = BG_MAP(screen_block & 31);                                       \
    const u16 *scene = (const u16 *)picture;                                       \
    const u16 *tile_count = (const u16 *)((const u8 *)scene + (8 + scene[0] * 2)); \
    tile_type *tiles = (tile_type *)((const u8 *)scene + (16 + scene[0] * 2));     \
    out_type *tiles_out = (out_type *)(tile_block + tile * 32);                    \
    const u16 *cell_count = (const u16 *)((const u8 *)tiles + *tile_count * 64);   \
    const u16 *cells = cell_count + 4

/* the first `count` cells on a map in RAM */
#define DRAW_PICTURE_CELLS(count)                    \
    for (i = 0; i < count; i++) {                    \
        u16 at = *cells++;                           \
        u16 entry = *cells++;                        \
        u16 cell = CELL_COLUMN(at);                  \
                                                     \
        at = CELL_ROW(at);                           \
        cell |= CELL_ROW_OFFSET(at);                 \
        cell += place;                               \
        *(map + cell) = CELL_TILE(entry) + tile / 2; \
    }

#endif
