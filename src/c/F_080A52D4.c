#include "global.h"

extern u32 exam_ui_maps_table;
extern u32 exam_ui_palettes_table;
extern u32 exam_ui_tiles_table;

void F_080A52D4(void) {
    LoadDataInWordChuncks((u32)&VRAM + 32800, *(s32 *)&exam_ui_tiles_table + 4,
                          *(s32 *)*(s32 *)&exam_ui_tiles_table);
    LoadDataInWordChuncks((u32)&VRAM + 61440, *(s32 *)&exam_ui_maps_table + 4,
                          *(s32 *)*(s32 *)&exam_ui_maps_table);
    F_080E1CBC((u32)&PLTT + 416, exam_ui_palettes_table, 64);
    LoadDataInWordChuncks((u32)&VRAM + 49184, ((s32 *)&exam_ui_tiles_table)[9] + 4,
                          *(s32 *)((s32 *)&exam_ui_tiles_table)[9]);
    LoadDataInWordChuncks((u32)&VRAM + 63488, ((s32 *)&exam_ui_maps_table)[9] + 4,
                          *(s32 *)((s32 *)&exam_ui_maps_table)[9]);
}
