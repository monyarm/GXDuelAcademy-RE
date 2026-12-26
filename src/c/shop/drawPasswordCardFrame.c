#include "global.h"
#include "sheets.h"

const u8 *GetCardFrameScene(u16 card);
const u16 *GetCardFramePalette(u16 card);
void CopyTile4bppAs8bpp(void *dst, const void *tile, u16 bank, u16 flips);

#define FRAME_WIDTH 14 /* tiles */

/* the frame of the card's picture, as tiles of 256 colors */
void DrawPasswordCardFrame(u16 card) {
    u16 *out = (u16 *)BG_TILE_ADDRESS(1, 2);
    const u8 *scene = GetCardFrameScene(card);
    const u16 *tile_count = (const u16 *)(scene + (8 + *scene * 2));
    const u8 *tiles = scene + (16 + *scene * 2);
    const u16 *cell_count = (const u16 *)(tiles + *tile_count * 32);
    const u16 *cells = cell_count + 4;
    u16 i;

    for (i = 0; i < *cell_count; i++) {
        u16 at = *cells++;
        u16 entry = *cells++;
        u16 place = ((at & 63) + HIGH_BYTE(at) * FRAME_WIDTH) * 32;
        u16 flips = entry & SCREEN_FLIP_MASK;
        u16 tile = entry & SCREEN_ID_MASK;

        CopyTile4bppAs8bpp(out + place, tiles + tile * 32, 4, flips);
    }
    scene = (const u8 *)GetCardFramePalette(card);
    LOAD_PALETTES(BG_PALETTE(4), scene, 1);
}
