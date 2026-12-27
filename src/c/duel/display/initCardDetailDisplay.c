#include "global.h"
#include "sheets.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "structs/CardDetailScreen.h"
#include "structs/SysState.h"
void ClearSprites(void *map);
void *SetTextCanvas(void *pixels);
void BgResetOffsets(void);
extern const u16 ui_system_debug_font_pal[];

void InitCardDetailDisplay(void) {
    SysState.gfx_flags = 33;
    REG_DISPCNT = DISPCNT_OBJ_1D;
    FastClearMemory(BG_TILE_ADDRESS(1, 0), 0x2000);
    FastClearMemory(&VRAM, 0x2800);
    ClearSprites(CardDetailScreen.sprites);
    SetTextCanvas(CardDetailScreen.text_canvas);
    REG_BG0CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0) | BGCNT_8BPP;
    REG_BG1CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(1) | BGCNT_REG_64x32;
    REG_BG2CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(4);
    REG_BG3CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(3);
    BgResetOffsets();
    LOAD_PALETTES(BG_PALETTE(0), ui_system_debug_font_pal, 1);
    LOAD_PALETTES(OBJ_PALETTE(0), ui_system_debug_font_pal, 1);
}
