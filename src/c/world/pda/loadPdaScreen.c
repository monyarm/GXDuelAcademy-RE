#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/pda.h"
#include "structs/SysState.h"

extern u8 PdaTextCanvas[], UnkRam_0202B140[];
extern const u8 ui_pda_dp_digits_pal_slifer[];
void SetTextCanvas(void *canvas);
void ClearSprites(void *sprites);
void BgResetOffsets(void);
void LoadDebugFont(void);
void LoadPdaBackgrounds(void);
void LoadPdaIcons(void);
void ShowPdaScreen(void);
void DrawPdaPageHeader(void);

void LoadPdaScreen(void) {
    SysState.gfx_flags = 1;
    SetTextCanvas(PdaTextCanvas);
    ClearSprites(UnkRam_0202B140);
    REG_DISPCNT = 0;
    FastClearMemory(&VRAM, 0x10000);
    BgResetOffsets();
    LoadDebugFont();
    ((u16 *)&PLTT)[8] = 0;
    REG_BG2CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(1);
    REG_BG1CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(2);
    REG_BG0CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(3);
    LoadPdaBackgrounds();
    LoadDataInWordChuncks(BG_PALETTE(14), ui_pda_dp_digits_pal_slifer + PdaScreen.dorm * 32, 32);
    LoadPdaIcons();
    ShowPdaScreen();
    DrawPdaPageHeader();
    PDA_SLIDE_IN(15);
    REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG2 | DISPCNT_OBJ;
    if (!SysState.mail_waiting) REG_DISPCNT |= DISPCNT_BG1;
}
