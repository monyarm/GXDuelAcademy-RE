#include "global.h"
#include "game/gfx.h"
#include "game/screen.h"
#include "structs/DebugMenu.h"
#include "structs/SysState.h"

void ClearSprites(void *map);
void FastClearMemory(void *dst, u32 size);
void BgResetOffsets(void);
void LoadDebugFont(void);
extern const u16 ui_system_debug_font_pal[];
extern const u8 ui_system_debug_font[];

/* in two frames; 1 when it is ready */
s32 SetUpDebugMenu(void) {
    u32 step = SysState.step_3;

    switch (step) {
        case 0:
            FastClearMemory(&DebugMenu, sizeof(DebugMenu));
            DebugMenu.row = 2;
            DebugMenu.duelist = 1;
            DebugMenu.story_duel = 0;
            SysState.step_3++;
            return 0;
        default:
            ClearSprites(&NextScreen);
            SysState.unk_174 = 3;
            REG_DISPCNT = 0;
            FastClearMemory(BG_TILE_ADDRESS(1, 0), 0x2000);
            FastClearMemory((void *)&VRAM, 0x800);
            BgResetOffsets();
            ClearScreenFade();
            LoadDebugFont();
            ClearSprites(&NextScreen);
            REG_BG0CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0);
            LoadDataInWordChuncks((void *)&PLTT, ui_system_debug_font_pal, 32);
            *(u16 *)&PLTT = 0;
            LoadDataInWordChuncks((void *)&OBJ_VRAM, ui_system_debug_font, 0x1000);
            LoadDataInWordChuncks((void *)&OBJ_PLTT, ui_system_debug_font_pal, 32);
            *(u16 *)&OBJ_PLTT = 0;
            return 1;
    }
}
