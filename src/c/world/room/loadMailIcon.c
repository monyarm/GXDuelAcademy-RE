#include "global.h"
#include "sheets.h"

extern const u8 ui_pda_mail_icon_pal[];

void LoadMailIcon(u32 a0, u32 a1) {
    LOAD_SHEET((a0 << 5) + (u32)&OBJ_VRAM, ui_pda_mail_icon);
    CopyData((a1 << 5) + (u32)&OBJ_PLTT, ui_pda_mail_icon_pal, 32);
}
