#include "global.h"
#include "game/pda.h"

s32 OpenPdaRecordMenu(u16 *step);
s32 F_080C4444(void);
s32 F_080C44D0(u16 *step);

/* the PDA's page of the duelists' records */
void RunPdaRecordPage(void) {
    switch (PdaScreen.page_step) {
        case 0:
            if (DrawPdaMenu()) PdaScreen.page_step = 1;
            break;
        case 1:
            if (OpenPdaRecordMenu(&PdaScreen.substep)) PdaScreen.page_step = 2;
            break;
        case 2:
            REG_BLDCNT = 0x1442;
            REG_BLDALPHA = 8 | 8 << 8;
            REG_DISPCNT |= DISPCNT_BG1;
            PdaScreen.page_step = 3;
        case 3:
            if (F_080C4444()) PdaScreen.page_step = 5;
            break;
        case 5:
            if (F_080C44D0(&PdaScreen.substep)) {
                CLOSE_PDA_PAGE();
            }
            break;
    }
}
