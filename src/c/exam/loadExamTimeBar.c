#include "global.h"

/* a tile sheet with its size in bytes */
struct SizedTiles
{
    u32 size;
    u8 tiles[0];
};
extern const struct SizedTiles *const exam_ui_tiles_table[];
extern const u16 *const exam_ui_palettes_table[];
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
void CopyData(void *dst, const void *src, u32 size);

void LoadExamTimeBar(void) {
    LoadDataInWordChuncks(BG_TILE_ADDRESS(2, 0x100), exam_ui_tiles_table[1]->tiles,
                          exam_ui_tiles_table[1]->size);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(2, 0x101), exam_ui_tiles_table[2]->tiles,
                          exam_ui_tiles_table[2]->size);
    CopyData(BG_PALETTE(15), exam_ui_palettes_table[1], 32);
}
