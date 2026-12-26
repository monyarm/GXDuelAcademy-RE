#include "global.h"

#include "game/gfx.h"

extern const struct SizedData *const exam_ui_tiles_table[], *const exam_ui_maps_table[];
extern const u16 *const exam_ui_palettes_table[];

void LoadExamBackground(void) {
    LoadDataInWordChuncks(BG_TILE_ADDRESS(2, 1), exam_ui_tiles_table[0]->data, exam_ui_tiles_table[0]->size);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 384), exam_ui_maps_table[0]->data, exam_ui_maps_table[0]->size);
    CopyData(BG_PALETTE(13), exam_ui_palettes_table[0], 64);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 1), exam_ui_tiles_table[9]->data, exam_ui_tiles_table[9]->size);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 448), exam_ui_maps_table[9]->data, exam_ui_maps_table[9]->size);
}
