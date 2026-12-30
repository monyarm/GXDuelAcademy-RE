#include "global.h"
#include "structs/TextBox.h"
#include "game/bg.h"
#include "game/textbox.h"
#include "structs/SysState.h"

void CopyData(void *dst, const void *src, u32 size);
void CallsFastClearMemory(void *dst, u32 size);

#define TILE 32 /* bytes */

/* without the frame */
#define INNER_WIDTH  (TEXT_BOX_WIDTH(size) - 2)
#define INNER_HEIGHT (TEXT_BOX_HEIGHT(size) - 2)

/* a row of the box with one tile repeated between its ends */
#define DRAW_FRAME_ROW()                                                    \
    *map++ = tile++ | palette;                                              \
    for (x = 1; x < TEXT_BOX_WIDTH(size) - 1; x++) *map++ = tile | palette; \
    tile++

/* puts the frame of a box on a BG among the BG's tiles, behind the inner tiles the text is drawn on, and the box in
   its map */
void LoadTextBoxBgFrame(u32 size) {
    struct TextBox *box = SysState.text_box;
    const u8 *frame;
    u8 *tiles;
    u16 *map, *cell;
    u16 palette, text_tile, tile;
    u32 x, y;

    if (box != NULL) {
        frame = blue_box_set[box->style];
        {
            u32 block = BG_TILE_BLOCK(box->bg);
            u32 at = box->tile * TILE + (u32)&VRAM;

            tiles = (u8 *)(block + at);
        }
        {
            u32 block = BG_MAP_BLOCK(box->bg);
            u32 at = box->screen_offset * 2 + (u32)&VRAM;

            map = (u16 *)(block + at);
        }
        palette = box->palette << 12;

        CopyData(tiles, frame + 4 * TILE, TILE); /* the middle one */
        CopyData(tiles + TILE, tiles, (INNER_WIDTH * INNER_HEIGHT - 1) * TILE);
        tiles += INNER_WIDTH * TILE * INNER_HEIGHT;
        CopyData(tiles, frame, 4 * TILE);
        frame += 5 * TILE;
        tiles += 4 * TILE;
        CopyData(tiles, frame, 4 * TILE);
        tiles += 4 * TILE;
        CallsFastClearMemory(tiles, TILE);

        text_tile = box->tile;
        tile = box->tile + INNER_WIDTH * INNER_HEIGHT;
        cell = (u16 *)(BG_MAP_BLOCK(box->bg) + (u32)&VRAM);
        for (x = 0; x < BG_MAP_WIDTH * 32; x++) *cell++ = tile + 8 | palette; /* the empty one */

        DRAW_FRAME_ROW();
        *map++ = tile++ | palette;
        map += BG_MAP_WIDTH - TEXT_BOX_WIDTH(size);
        for (y = 1; y < TEXT_BOX_HEIGHT(size) - 1; y++) {
            *map++ = tile | palette;
            for (x = 1; x < TEXT_BOX_WIDTH(size) - 1; x++) *map++ = text_tile++ | palette;
            *map++ = tile + 1 | palette;
            map += BG_MAP_WIDTH - TEXT_BOX_WIDTH(size);
        }
        tile += 2;
        DRAW_FRAME_ROW();
        *map++ = tile++ | palette;
    }
}
