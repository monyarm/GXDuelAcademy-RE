#include "global.h"
#include "structs/PdaScreen.h"

s32 DrawPdaLinkEntries(void);
void F_080C86CC(void);
s32 RunCardTrade(void);
void LoadPdaScreen(void);
s32 F_080C672C(void);
s32 F_080C51C4(void);

/* one step of the PDA's card trade; 1 once it is over */
s32 F_080C62C8(void) {
    switch (PdaScreen.unk_10_4) {
        case 0:
            if (DrawPdaLinkEntries()) PdaScreen.unk_10_4 = 1;
            break;
        case 1:
            F_080C86CC();
            PdaScreen.unk_10_4 = 3;
            break;
        case 3:
            if (RunCardTrade()) PdaScreen.unk_10_4 = 4;
            break;
        case 4:
            LoadPdaScreen();
            PdaScreen.unk_10_4 = 5;
            break;
        case 5:
            if (F_080C672C()) PdaScreen.unk_10_4 = 7;
            break;
        case 7:
            if (F_080C51C4()) {
                PdaScreen.unk_10_4 = 0;
                PdaScreen.unk_0_13 = 0;
                PdaScreen.unk_0_15 = 15;
                PdaScreen.unk_4 = 0;
                return 1;
            }
            break;
    }
    return 0;
}
