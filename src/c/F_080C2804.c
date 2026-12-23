#include "global.h"
#include "structs/TextState.h"
#include "structs/PdaScreen.h"

extern const u8 scene_pda_ui_2[];
void CardPileBackgroundLoad(void *, u32, u32, u32, u32, const void *);
void F_080E27CC(void);
void BgResetOffsets(void);
void F_080C46A4(void);
void ShowPdaScreen(void);
void F_080C4BDC(void);

/* opens a PDA page, one step per call; 1 once it is shown */
s32 F_080C2804(void) {
    switch (PdaScreen.unk_12) {
        case 0:
            REG_DISPCNT &= ~DISPCNT_BG1;
            CardPileBackgroundLoad((u8 *)&VRAM + 0x800, 2, 0, 13, 0x120, scene_pda_ui_2);
            PdaScreen.unk_12++;
            break;
        case 1:
            F_080E27CC();
            ((u16 *)&PLTT)[8] = 0;
            PdaScreen.unk_12++;
            break;
        case 2:
            FastClearMemory((u8 *)&VRAM + 0x1000, 0x800);
            BgResetOffsets();
            REG_BLDCNT = 0;
            REG_BLDALPHA = 0;
            REG_DISPCNT &= ~DISPCNT_BG3;
            F_080C46A4();
            PdaScreen.unk_12++;
            break;
        case 3:
            ShowPdaScreen();
            PdaScreen.unk_12++;
            break;
        case 4:
            REG_DISPCNT |= DISPCNT_BG1;
            F_080C4BDC();
            PdaScreen.unk_12 = 0;
            return 1;
    }
    return 0;
}
