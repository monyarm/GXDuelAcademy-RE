#include "global.h"

extern u32 exam_ui_palettes_table;
extern u32 exam_ui_tiles_table;

struct Off0
{
    u8 _pad0[4];
    s32 m4;
    s32 m8;
};
struct Off1
{
    u8 _pad0[4];
    s32 m4;
};
void F_080A556C(void) {
    LoadDataInWordChuncks((u32)&VRAM + 40960, ((struct Off0 *)&exam_ui_tiles_table)->m4 + 4,
                          *(s32 *)((struct Off0 *)&exam_ui_tiles_table)->m4);
    LoadDataInWordChuncks((u32)&VRAM + 40992, ((struct Off0 *)&exam_ui_tiles_table)->m8 + 4,
                          *(s32 *)((struct Off0 *)&exam_ui_tiles_table)->m8);
    F_080E1CBC((u32)&PLTT + 480, ((struct Off1 *)&exam_ui_palettes_table)->m4, 32);
}
