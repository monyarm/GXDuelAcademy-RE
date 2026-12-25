#include "global.h"

extern u32 bg_menu_b;
extern u32 bg_menu_b_map_1;
extern u32 bg_menu_b_pal_0;
extern u32 ui_system_debug_font_pal;

s32 F_080E92D4(void) {
    volatile u16 *v0;
    DrawEraseDataWarning();
    BgResetOffsets();
    REG_BG0CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(26);
    REG_BG3CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(30) | BGCNT_REG_32x64;
    LoadDataInWordChuncks((u32)&PLTT + 32, &bg_menu_b_pal_0, 32);
    LoadDataInWordChuncks((u32)&VRAM + 26656, &bg_menu_b, 158 << 4);
    CopyScreenMap((u32)&VRAM + 61440, &bg_menu_b_map_1, 5150, 1, 208 << 2);
    LoadDataInWordChuncks((u32)&PLTT, &ui_system_debug_font_pal, 32);
    FadeScreenToBlack();
    v0 = (u16 *)&REG_DISPCNT;
    *v0 = *v0 | 144 << 4;
    StopMusic();
    return 1;
}
