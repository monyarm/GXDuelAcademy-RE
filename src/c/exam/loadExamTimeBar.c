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
    LoadDataInWordChuncks((u8 *)&VRAM + 0xA000, exam_ui_tiles_table[1]->tiles, exam_ui_tiles_table[1]->size);
    LoadDataInWordChuncks((u8 *)&VRAM + 0xA020, exam_ui_tiles_table[2]->tiles, exam_ui_tiles_table[2]->size);
    CopyData((u8 *)&PLTT + 0x1E0, exam_ui_palettes_table[1], 32);
}
