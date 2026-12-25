#include "global.h"
#include "strings/system_string.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/text.h"

#include "structs/ScreenWork.h"
#include "structs/SpecialWin.h"
extern const u16 ui_system_debug_font_pal[];
extern const u16 bg_menu_d_pal_0[];
extern const u8 bg_menu_d[];
extern const u16 bg_menu_d_map_0[];
void FadeScreenToBlack(void);
void CopyScreenMap(void *cells, const void *map, u32 size, u32 bank, u32 first_tile);
void F_08026D20(void);

s32 LoadLinkErrorScreen(void) {
    u16 tile;
    u16 *map;
    s32 i, j, x;
    const char *text;

    FastClearMemory(&VRAM, 0x18000);
    ClearSprites(&ScreenWork);
    SetTextCanvas(&SpecialWinScreen);
    FadeScreenToBlack();
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    REG_BG0CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0);
    REG_BG1CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(1);
    LoadDataInWordChuncks(&PLTT, ui_system_debug_font_pal, 32);
    LoadDataInWordChuncks(BG_PALETTE(10), bg_menu_d_pal_0, 32);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 1), bg_menu_d, 0x920);
    CopyScreenMap(BG_MAP(1), bg_menu_d_map_0, 0x141E, 0, 0);
    REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG1;
    tile = 74;
    map = BG_MAP_CELL(0, 1, 14);
    for (i = 0; i <= 3; i++) {
        for (j = 0; j <= 27; j++) map[j] = tile++;
        map += 32;
    }
    InitTextCanvasWrap(28, 4, 1, 2);
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    text = str_transmission_error;
    x = GetTextWidth(text);
    x = (224 - x) / 2;
    DrawText(x, 11, 0x2008, text);
    DrawText(x, 11, 7, text);
    CopyTextToBg(BG_TILE_ADDRESS(1, 0x4A), 0);
    DuelFieldState.step = 0;
    F_08026D20();
    return 1;
}
