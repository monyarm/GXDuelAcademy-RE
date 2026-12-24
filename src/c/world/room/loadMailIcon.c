#include "global.h"

extern u32 ui_pda_mail_icon;
extern u32 ui_pda_mail_icon_pal;

void LoadMailIcon(u32 a0, u32 a1) {
    LoadTiles2D((a0 << 5) + (u32)&OBJ_VRAM, &ui_pda_mail_icon, 4, 2);
    CopyData((a1 << 5) + (u32)&OBJ_PLTT, &ui_pda_mail_icon_pal, 32);
}
