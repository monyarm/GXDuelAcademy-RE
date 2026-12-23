#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "structs/PdaScreen.h"
#include "structs/SysState.h"

extern u8 PdaTextBox[], UnkRam_0202B140[];
extern const u8 ui_pda_dp_digits_pal_slifer[];
void SetTextCanvas(void *canvas);
void ClearSprites(void *sprites);
void BgResetOffsets(void);
void F_080E27CC(void);
void LoadPdaBackgrounds(void);
void F_080C46A4(void);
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
    F_080C46A4();
    ShowPdaScreen();
    F_080C4BDC();
    PdaScreen.unk_0_13 = 0;
    PdaScreen.unk_0_15 = 15;
    PdaScreen.unk_4 = 0;
    REG_DISPCNT |= 0x1500;
    if (!SysState.unk_222_6) REG_DISPCNT |= DISPCNT_BG1;
}
