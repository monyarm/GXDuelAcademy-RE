#include "global.h"
#include "structs/TextState.h"
#include "game/fade.h"
#include "game/text.h"
#include "strings/duelist_names.h"
#include "structs/DebugMenu.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

void DrawDebugDuelistName(u32 duelist);
void DrawDebugCategory(u32 category);
void FadeScreenToBlack(void);
s32 FadeIn(u32 frames);
u8 DebugMenuCanvas[] asm("ScreenWork+0x10");

/* in three steps; 1 at the end */
s32 LoadDebugMenu(void) {
    switch (SysState.step_3) {
        case 0: {
            u16 *map;
            u16 tile;
            s32 i;

            FadeScreenToBlack();
            SetTextCanvas(DebugMenuCanvas);
            map = (u16 *)&VRAM;
            tile = 32;
            for (i = 0; i < 0x400; i++) *map++ = tile++;
            FastClearMemory(BG_TILE_ADDRESS(1, 0x20), 0x5000);
            SysState.step_3++;
            break;
        }
        case 1:
            InitTextCanvas(32, 20);
            TextState.ascii = 0;
            TextState.large = 1;
            SELECT_FONT_GLYPHS();
            DrawText(33, 9, 1, str_debug_menu_title);
            DrawText(32, 8, 5, str_debug_menu_title);
            DrawText(16, 32, 7, str_debug_link_duel);
            DrawText(16, 48, 7, str_debug_cpu_duel);
            DrawText(16, 64, 7, str_debug_duel_puzzle);
            DrawText(16, 80, 7, str_debug_tutorial);
            DrawText(16, 96, 7, str_debug_practical_exam);
            DrawText(16, 112, 7, str_debug_event_duel);
            CopyTextToBg(BG_TILE_ADDRESS(1, 0x20), 0);
            DrawDebugDuelistName(DebugMenu.duelist);
            DrawDebugCategory(DebugMenu.values[5]);
            SysState.step_3++;
            break;
        default:
            REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_OBJ;
            return (u16)FadeIn(4);
    }
    return 0;
}
