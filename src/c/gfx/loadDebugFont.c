#include "global.h"
#include "sheets.h"

extern const u8 ui_system_debug_font_pal[];

void LoadDebugFont(s32 a0, s32 a1, s32 a2, s32 a3) {
    s32 v0;
    LOAD_PALETTES(BG_PALETTE(0), ui_system_debug_font_pal, 1);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 0), ui_system_debug_font, 128);
    v0 = 0;
    *BG_COLOR(0) = v0;
    LOAD_PALETTES(OBJ_PALETTE(0), ui_system_debug_font_pal, 1);
    LoadDataInWordChuncks(&OBJ_VRAM, ui_system_debug_font, 128);
    *OBJ_COLOR(0) = v0;
    return;
}
