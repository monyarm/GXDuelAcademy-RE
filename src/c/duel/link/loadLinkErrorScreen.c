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

/* shows the message that the link has failed */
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
    REG_BG0CNT = 4;
    REG_BG1CNT = 0x105;
    LoadDataInWordChuncks(&PLTT, ui_system_debug_font_pal, 32);
    LoadDataInWordChuncks((u16 *)&PLTT + 160, bg_menu_d_pal_0, 32);
    LoadDataInWordChuncks((u8 *)&VRAM + 0x4020, bg_menu_d, 0x920);
    CopyScreenMap((u8 *)&VRAM + 0x800, bg_menu_d_map_0, 0x141E, 0, 0);
    REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG1;
    tile = 74;
    map = (u16 *)&VRAM + 0x1C1;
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
    CopyTextToBg((u8 *)&VRAM + 0x4940, 0);
    DuelFieldState.step = 0;
    F_08026D20();
    return 1;
}
