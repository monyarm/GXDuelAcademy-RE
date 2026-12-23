#include "global.h"
#include "structs/PdaScreen.h"

s32 F_080C4E78(void);
s32 F_080C672C(void);
s32 DrawPdaLinkEntries(void);
s32 RunPdaLinkEntries(void);
s32 F_080C685C(void);

/* the steps around the PDA's link page: it slides in, runs and slides out */
void RunPdaLinkPage(void) {
    switch (PdaScreen.unk_10_0) {
        case 0:
            if (F_080C4E78()) PdaScreen.unk_10_0 = 1;
            break;
        case 1:
            if (F_080C672C()) {
                PdaScreen.unk_0_13 = 0;
                PdaScreen.unk_0_15 = 15;
                PdaScreen.unk_4 = 0;
                PdaScreen.unk_10_0 = 2;
            }
            break;
        case 2:
            if (DrawPdaLinkEntries()) PdaScreen.unk_10_0 = 3;
            break;
        case 3:
            if (RunPdaLinkEntries()) {
                PdaScreen.unk_0_13 = 2;
                PdaScreen.unk_0_15 = 0;
                PdaScreen.unk_4 = 0;
                PdaScreen.unk_10_0 = 4;
            }
            break;
        case 4:
            if (DrawPdaLinkEntries()) PdaScreen.unk_10_0 = 5;
            break;
        case 5:
            if (F_080C685C()) {
                PdaScreen.unk_10_0 = 0;
                PdaScreen.unk_14 = 0;
                PdaScreen.unk_0_13 = 0;
                PdaScreen.unk_0_15 = 15;
                PdaScreen.unk_4 = 0;
            }
            break;
    }
}
