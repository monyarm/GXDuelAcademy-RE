#include "global.h"

extern u32 ui_system_debug_font;
extern u32 ui_system_debug_font_pal;

void F_080E27CC(s32 a0, s32 a1, s32 a2, s32 a3) {
    s32 v0;
    LoadDataInWordChuncks(160 << 19, &ui_system_debug_font_pal, 32);
    LoadDataInWordChuncks((u32)&VRAM + 16384, &ui_system_debug_font, 128);
    v0 = 0;
    *(u16 *)(160 << 19) = v0;
    LoadDataInWordChuncks(&OBJ_PLTT, &ui_system_debug_font_pal, 32);
    LoadDataInWordChuncks(&OBJ_VRAM, &ui_system_debug_font, 128);
    *(u16 *)&OBJ_PLTT = v0;
    return;
}
