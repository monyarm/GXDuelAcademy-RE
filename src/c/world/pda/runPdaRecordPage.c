#include "global.h"
#include "structs/PdaScreen.h"

s32 F_080C4E78(void);
s32 OpenPdaRecordMenu(u16 *step);
s32 F_080C4444(void);
s32 F_080C44D0(u16 *step);

/* the PDA's page of the duelists' records */
void RunPdaRecordPage(void) {
    switch (PdaScreen.unk_10_0) {
        case 0:
            if (F_080C4E78()) PdaScreen.unk_10_0 = 1;
            break;
        case 1:
            if (OpenPdaRecordMenu(&PdaScreen.unk_12)) PdaScreen.unk_10_0 = 2;
            break;
        case 2:
            REG_BLDCNT = 0x1442;
            REG_BLDALPHA = 8 | 8 << 8;
            REG_DISPCNT |= DISPCNT_BG1;
            PdaScreen.unk_10_0 = 3;
        case 3:
            if (F_080C4444()) PdaScreen.unk_10_0 = 5;
            break;
        case 5:
            if (F_080C44D0(&PdaScreen.unk_12)) {
                PdaScreen.unk_10_0 = 0;
                PdaScreen.unk_14 = 0;
                PdaScreen.unk_0_13 = 0;
                PdaScreen.unk_0_15 = 15;
                PdaScreen.unk_4 = 0;
            }
            break;
    }
}
