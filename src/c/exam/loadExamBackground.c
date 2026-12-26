#include "global.h"

extern u32 exam_ui_maps_table;
extern u32 exam_ui_palettes_table;
extern u32 exam_ui_tiles_table;

void LoadExamBackground(void) {
    LoadDataInWordChuncks(BG_TILE_ADDRESS(2, 1), *(s32 *)&exam_ui_tiles_table + 4,
                          *(s32 *)*(s32 *)&exam_ui_tiles_table);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 384), *(s32 *)&exam_ui_maps_table + 4,
                          *(s32 *)*(s32 *)&exam_ui_maps_table);
    CopyData(BG_PALETTE(13), exam_ui_palettes_table, 64);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 1), ((s32 *)&exam_ui_tiles_table)[9] + 4,
                          *(s32 *)((s32 *)&exam_ui_tiles_table)[9]);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 448), ((s32 *)&exam_ui_maps_table)[9] + 4,
                          *(s32 *)((s32 *)&exam_ui_maps_table)[9]);
}
