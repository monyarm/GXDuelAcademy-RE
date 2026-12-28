#include "global.h"
#include "sheets.h"

extern const u8 ui_pda_mail_icon_pal[];

void LoadMailIcon(u32 tile, u32 palette) {
    LOAD_SHEET(tile * 32 + (u32)&OBJ_VRAM, ui_pda_mail_icon);
    CopyData(palette * 32 + (u32)&OBJ_PLTT, ui_pda_mail_icon_pal, 32);
}
