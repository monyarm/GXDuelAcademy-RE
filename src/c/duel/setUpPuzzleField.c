#include "global.h"
#include "duels.h"
#include "sheets.h"
#include "game/gfx.h"
#include "structs/Duelist.h"
#include "structs/LaterScreen.h"
#include "structs/SysState.h"

extern const u16 ui_system_debug_font_pal[];
void FastClearMemory(void *dst, s32 size);
void SetUpPowerBondDemo(void);
void SetUpCyberEndDemo(void);
void BgResetOffsets(void);

/* sets up the field of a duel that starts in the middle, and the screen of the debug font */
void SetUpPuzzleField(void) {
    s32 i;
    u16 *cell;
    u16 tile;

    switch (SysState.duel) {
        case POWER_BOND_DUEL:
            FastClearMemory(&Duelist[1], sizeof(Duelist[1]));
            FastClearMemory(&Duelist[0], sizeof(Duelist[0]));
            SetUpPowerBondDemo();
            break;
        case CYBER_END_DUEL:
            FastClearMemory(&Duelist[1], sizeof(Duelist[1]));
            FastClearMemory(&Duelist[0], sizeof(Duelist[0]));
            SetUpCyberEndDemo();
            break;
    }
    SysState.gfx_flags = 3;
    REG_DISPCNT = 0;
    FastClearMemory(BG_TILE_ADDRESS(1, 0), 0x2000);
    FastClearMemory(&VRAM, 0x800);
    cell = BG_MAP_CELL(0, 0, 8);
    tile = 16;
    for (i = 0; i < 128; i++) *cell++ = tile++;
    BgResetOffsets();
    ClearScreenFade();
    REG_BG0CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0);
    LOAD_PALETTES(BG_PALETTE(0), ui_system_debug_font_pal, 1);
    *BG_COLOR(0) = 0;
    LaterScreen.step = 0;
}
