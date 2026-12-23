#include "global.h"
#include "structs/MapMenu.h"
#include "game/gfx.h"
#include "game/screen.h"
#include "structs/SysState.h"

void ClearSprites(void *map);
void FastClearMemory(void *dst, u32 size);
void BgResetOffsets(void);
void F_080E27CC(void);
extern struct
{
    u8 unk_0_0:3;
    u8 unk_0_3:5;
    u8 unk_1;
    u16 duelist;
    u16 unk_4;
    u8 unk_6[14];
} DebugMenu;
extern const u16 ui_system_debug_font_pal[];
extern const u8 ui_system_debug_font[];

/* sets the debug menu up in two frames; 1 when it is ready */
s32 SetUpDebugMenu(void) {
    u32 step = SysState.step_3;

    switch (step) {
        case 0:
            FastClearMemory(&DebugMenu, 20);
            DebugMenu.unk_0_0 = 2;
            DebugMenu.duelist = 1;
            DebugMenu.unk_4 = 0;
            SysState.step_3++;
            return 0;
        default:
            ClearSprites(&NextScreen);
            SysState.unk_174 = 3;
            REG_DISPCNT = 0;
            FastClearMemory((u8 *)&VRAM + 0x4000, 0x2000);
            FastClearMemory((void *)&VRAM, 0x800);
            BgResetOffsets();
            ClearScreenFade();
            F_080E27CC();
            ClearSprites(&NextScreen);
            REG_BG0CNT = 5;
            LoadDataInWordChuncks((void *)&PLTT, ui_system_debug_font_pal, 32);
            *(u16 *)&PLTT = 0;
            LoadDataInWordChuncks((void *)&OBJ_VRAM, ui_system_debug_font, 0x1000);
            LoadDataInWordChuncks((void *)&OBJ_PLTT, ui_system_debug_font_pal, 32);
            *(u16 *)&OBJ_PLTT = 0;
            return 1;
    }
}
