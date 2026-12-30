#ifndef GAME_BG_H
#define GAME_BG_H

void FastClearMemory(void *dst, s32 size);

/* Clears the first BG map block (VRAM + 0) and fills rows 5..10 with tiles 0x10..0xCF and rows
   3..4 with tiles 0xD0..0x10F, in order (FillLanguageSelectTileMap and FillDebugMenuTileMap, two copies of the same
   code). */
static inline void FillLinearTileMap(void) {
    u16 *p;
    u16 v;
    s32 n;

    FastClearMemory(VRAM, 0x800);
    p = (u16 *)(VRAM + 0x140);
    v = 0x10;
    n = 0xBF;
    do {
        u16 t = v;
        v = t + 1;
        *p = t;
        p++;
        n--;
    } while (n >= 0);
    p = (u16 *)(VRAM + 0xC0);
    v = 0xD0;
    n = 0x3F;
    do {
        u16 t = v;
        v = t + 1;
        *p = t;
        p++;
        n--;
    } while (n >= 0);
}

/* a cell of a text BG's screen map */
struct MapCell
{
    u16 tile:10;
    u16 h_flip:1;
    u16 v_flip:1;
    u16 palette:4;
};

/* where the tiles and the screen map of BG `bg` start in VRAM, from its control register */
#define BG_TILE_BLOCK(bg) (((&REG_BG0CNT)[bg] & BGCNT_CHARBASE_MASK) << 12)
#define BG_MAP_BLOCK(bg)  (((&REG_BG0CNT)[bg] & BGCNT_SCREENBASE_MASK) << 3)

/* numbers a rectangle of a 32-tile wide BG map with the tiles in order */
static inline void FillTileRect(u16 *map, u16 tile, s32 last_column, s32 last_row) {
    s32 row, column;

    for (row = 0; row <= last_row; row++) {
        for (column = 0; column <= last_column; column++) map[column] = tile++;
        map += 32;
    }
}

/* draws the cells of a 30-tile wide screen map that are not blank, into a 32-tile wide BG map; uses the locals
   `map`, `src`, `x` and `y` */
#define DRAW_SCREEN_MAP(cells, screen_map, rows, first_tile) \
    map = cells;                                             \
    src = screen_map;                                        \
    for (y = 0; y < (rows); y++) {                           \
        u16 *row = map;                                      \
                                                             \
        for (x = 0; x < 30; x++) {                           \
            u16 tile_bits = 0x3FF;                           \
                                                             \
            if (tile_bits & *src) row[x] = *src first_tile;  \
            src++;                                           \
        }                                                    \
        map += 32;                                           \
    }

#endif
