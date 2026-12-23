#include "global.h"
#include "structs/TextState.h"
#include "structs/PdaScreen.h"
void F_080E27CC(void);
void F_080C46A4(void);
void ShowPdaScreen(void);
void F_080C4BDC(void);
void CardPileBackgroundLoad(void *map, u32, u32, u32, u32, const void *scene);
extern const u8 scene_pda_ui_2[];

s32 F_080C3800(void) {
    switch (PdaScreen.unk_12) {
        case 0:
            F_080E27CC();
            ((u16 *)&PLTT)[8] = 0;
            CardPileBackgroundLoad((u8 *)&VRAM + 0x800, 2, 0, 13, 0x120, scene_pda_ui_2);
            REG_DISPCNT &= ~DISPCNT_BG3;
            PdaScreen.unk_12++;
            break;
        case 1:
            F_080C46A4();
            PdaScreen.unk_12++;
            break;
        case 2:
            ShowPdaScreen();
            PdaScreen.unk_12++;
            break;
        case 3:
            F_080C4BDC();
            PdaScreen.unk_12 = 0;
            return 1;
    }
    return 0;
}
