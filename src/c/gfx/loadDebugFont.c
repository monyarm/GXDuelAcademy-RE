#include "global.h"
#include "sheets.h"

extern const u8 ui_system_debug_font_pal[];

void LoadDebugFont(s32 unused0, s32 unused1, s32 unused2, s32 unused3) {
    s32 color;
    LOAD_PALETTES(BG_PALETTE(0), ui_system_debug_font_pal, 1);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 0), ui_system_debug_font, 128);
    color = 0;
    *BG_COLOR(0) = color;
    LOAD_PALETTES(OBJ_PALETTE(0), ui_system_debug_font_pal, 1);
    LoadDataInWordChuncks(&OBJ_VRAM, ui_system_debug_font, 128);
    *OBJ_COLOR(0) = color;
    return;
}
