#include "global.h"
#include "sheets.h"

extern u32 bg_menu_b_map_1;
extern const u8 bg_menu_b_pal_0[];
extern const u8 ui_system_debug_font_pal[];

s32 ShowEraseDataWarning(void) {
    volatile u16 *unused;
    DrawEraseDataWarning();
    BgResetOffsets();
    REG_BG0CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(26);
    REG_BG3CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(30) | BGCNT_REG_32x64;
    LOAD_PALETTES(BG_PALETTE(1), bg_menu_b_pal_0, 1);
    LOAD_TILES(BG_TILE_ADDRESS(0, 833), bg_menu_b);
    CopyScreenMap(BG_MAP(30), &bg_menu_b_map_1, MAP_SIZE(30, 20), 1, 832);
    LOAD_PALETTES(BG_PALETTE(0), ui_system_debug_font_pal, 1);
    FadeScreenToBlack();
    REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG3;
    StopMusic();
    return 1;
}
