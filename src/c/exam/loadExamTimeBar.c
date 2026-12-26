#include "global.h"
#include "game/gfx.h"

extern const struct SizedData *const exam_ui_tiles_table[];
extern const u16 *const exam_ui_palettes_table[];
void CopyData(void *dst, const void *src, u32 size);

void LoadExamTimeBar(void) {
    LoadDataInWordChuncks(BG_TILE_ADDRESS(2, 0x100), exam_ui_tiles_table[1]->data,
                          exam_ui_tiles_table[1]->size);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(2, 0x101), exam_ui_tiles_table[2]->data,
                          exam_ui_tiles_table[2]->size);
    CopyData(BG_PALETTE(15), exam_ui_palettes_table[1], 32);
}
