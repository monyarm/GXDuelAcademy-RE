#include "global.h"
#include "sheets.h"
#include "game/boot_screens.h"
#include "game/text.h"
#include "structs/TextState.h"

#define TEXT_TILE 32 /* the first one of the text, which covers the screen */

extern const u16 ui_system_debug_font_pal[];
extern const char str_licensed_by_nintendo[];
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
s32 GetAsciiTextWidth(const void *text);
s32 DrawTitleText(u32 x, u32 y, u16 color, const void *text);

/* "Licensed by Nintendo", then the Konami logo */
u16 RunWesternBootScreens(void) {
    switch (SysState.step_2) {
        case 0: {
            u16 *cell;
            u16 tile;
            s32 i, x;

            REG_DISPCNT = 0;
            REG_BG0CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(1);
            LOAD_PALETTES(BG_PALETTE(0), ui_system_debug_font_pal, 1);
            cell = (u16 *)&VRAM;
            tile = TEXT_TILE;
            for (i = 0; i < 32 * 32; i++) *cell++ = tile++;
            InitTextCanvas(32, 20);
            TextState.ascii = 1;
            TextState.large = 1;
            SELECT_FONT_GLYPHS();
            x = (240 - GetAsciiTextWidth(str_licensed_by_nintendo)) / 2;
            DrawTitleText(x + 1, 75, 0xC00 | TEXT_LIGHT_GRAY, str_licensed_by_nintendo);
            DrawTitleText(x, 74, 0xC00 | TEXT_DARK_GRAY, str_licensed_by_nintendo);
            CopyTextToBg(BG_TILE_ADDRESS(1, TEXT_TILE), TEXT_WHITE);
            REG_DISPCNT |= DISPCNT_BG0;
            SysState.step_2++;
            return 0;
        }
        case 3:
            if (FadeOutToWhite(2)) {
                SHOW_KONAMI_LOGO();
                SysState.step_2++;
            }
            return 0;
        case 1:
        case 4:
            if (FadeInFromWhite(2)) {
                SysState.step_3 = 0;
                SysState.step_2++;
            }
            return 0;
        case 2:
        case 5:
            if (CountBootScreenFrame() == BOOT_SCREEN_FRAMES) SysState.step_2++;
            return 0;
    }
    return FadeOut(2);
}
