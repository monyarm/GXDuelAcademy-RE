#include "global.h"

extern u32 OBJ_PLTT;
extern u32 OBJ_VRAM;
extern u32 ui_pda_mail_icon;
extern u32 ui_pda_mail_icon_pal;

void F_0809C760(u32 a0, u32 a1) {
    F_080E3D74((a0 << 5) + (u32)&OBJ_VRAM, &ui_pda_mail_icon, 4, 2);
    F_080E1CBC((a1 << 5) + (u32)&OBJ_PLTT, &ui_pda_mail_icon_pal, 32);
}
