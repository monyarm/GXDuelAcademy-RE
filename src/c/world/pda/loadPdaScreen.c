#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/pda.h"
#include "structs/SysState.h"

extern u8 PdaTextBox[], UnkRam_0202B140[];
extern const u8 ui_pda_dp_digits_pal_slifer[];
void SetTextCanvas(void *canvas);
void ClearSprites(void *sprites);
void BgResetOffsets(void);
void F_080E27CC(void);
void LoadPdaBackgrounds(void);
void LoadPdaIcons(void);
void ShowPdaScreen(void);
void F_080C4BDC(void);

/* loads the PDA's screen */
void LoadPdaScreen(void) {
    SysState.unk_174 = 1;
    SetTextCanvas(PdaTextBox);
    ClearSprites(UnkRam_0202B140);
    REG_DISPCNT = 0;
    FastClearMemory(&VRAM, 0x10000);
    BgResetOffsets();
    F_080E27CC();
    ((u16 *)&PLTT)[8] = 0;
    REG_BG2CNT = 0x106;
    REG_BG1CNT = 0x209;
    REG_BG0CNT = 0x304;
    LoadPdaBackgrounds();
    LoadDataInWordChuncks((u8 *)&PLTT + 0x1C0, ui_pda_dp_digits_pal_slifer + PdaScreen.unk_20_0 * 32, 32);
    LoadPdaIcons();
    ShowPdaScreen();
    F_080C4BDC();
    PDA_SLIDE_IN(15);
    REG_DISPCNT |= 0x1500;
    if (!SysState.mail_waiting) REG_DISPCNT |= DISPCNT_BG1;
}
