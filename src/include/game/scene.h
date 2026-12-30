#ifndef GAME_SCENE_H
#define GAME_SCENE_H

#include "global.h"

/* a scene (a picture of BG tiles, tools/gxda/scenes.py): its colors, its tiles, and for each cell its place (column,
   row << 8) and map entry. Before each of the three stands how many there are, in 8 bytes */
#define SCENE_PARTS                                                                    \
    const u16 *color_count = scene;                                                    \
    const u16 *tile_count = (const u16 *)((const u8 *)scene + (*color_count * 2 + 8)); \
    const u8 *tiles = (const u8 *)scene + (*color_count * 2 + 16)
#define SCENE_CELLS(tile_size)                                                \
    const u16 *cell_count = (const u16 *)(tiles + *tile_count * (tile_size)); \
    const u16 *cells = cell_count + 4

/* writes the cells of a scene into a screen map from cell `place` on, with the scene's tiles from number `first_tile` on; what
   lies right of 32 columns goes into the next map. `colors` is the palette's part of a map entry; `before` can work
   something out of the entry first */
#define DRAW_SCENE_CELLS(before, first_tile, colors)            \
    for (i = 0; i < *cell_count; i++) {                         \
        u16 *block;                                             \
        u16 at = *cells++;                                      \
        u16 entry = *cells++;                                   \
        u16 x = at & 63;                                        \
        u16 y, cell;                                            \
        u16 flip;                                               \
                                                                \
        at &= 0xFF00;                                           \
        block = map;                                            \
        y = at / 8;                                             \
        cell = x | y;                                           \
        flip = entry & SCREEN_FLIP_MASK;                        \
        before;                                                 \
        if (x >= BG_MAP_WIDTH) {                                \
            block += BG_MAP_WIDTH * BG_MAP_WIDTH;               \
            y |= x - BG_MAP_WIDTH;                              \
            cell = y;                                           \
        }                                                       \
        cell += place;                                          \
        entry &= SCREEN_ID_MASK;                                \
        block[cell] = flip | (entry + (first_tile)) | (colors); \
    }

/* puts a scene's tiles and colors in place for a BG and draws its cells into `map`; how many tiles it has */
u32 LoadSceneToBg(void *map, u16 bg, u16 place, u16 palette, u16 tile, const void *scene);
/* the same for a scene of 256-color tiles; `tile` still counts 32 bytes */
u16 LoadScene8bppToBg(u16 *map, u16 bg, u16 place, u16 palette, u16 tile, const void *scene);

#endif
