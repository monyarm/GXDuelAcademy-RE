#include "global.h"
#include "game/pda.h"

s32 OpenPdaSettings(u16 *step);
s32 RunPdaSettings(void);
s32 ClosePdaSettings(u16 *step);

void RunPdaSettingsPage(void) {
    switch (PdaScreen.page_step) {
        case 0:
            if (DrawPdaMenu()) PdaScreen.page_step = 1;
            break;
        case 1:
            if (OpenPdaSettings(&PdaScreen.substep)) PdaScreen.page_step = 2;
            break;
        case 2:
            REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG1) | BLDCNT_BOT(BLDCNT_BG2 | BLDCNT_OBJ);
            REG_BLDALPHA = BLEND_WEIGHTS(8, 8);
            REG_DISPCNT |= DISPCNT_BG1;
            PdaScreen.page_step = 3;
        case 3:
            if (RunPdaSettings()) PdaScreen.page_step = 5;
            break;
        case 5:
            if (ClosePdaSettings(&PdaScreen.substep)) {
                CLOSE_PDA_PAGE();
            }
            break;
    }
}
