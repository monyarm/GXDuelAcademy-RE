#include "global.h"
#include "structs/PdaScreen.h"

s32 F_080C4E78(void);
s32 F_080C3090(void);
s32 F_080C2BD0(void);
s32 F_080C3140(void);
s32 F_080C3800(void);

/* the PDA's page of messages: list, message and the slides between them */
void RunPdaMailPage(void) {
    switch (PdaScreen.unk_10_0) {
        case 0:
            if (F_080C4E78()) {
                PdaScreen.unk_12 = 0;
                PdaScreen.unk_10_0 = 1;
            }
            break;
        case 1:
            if (F_080C3090()) {
                PdaScreen.unk_0_13 = 0;
                PdaScreen.unk_0_15 = 20;
                PdaScreen.unk_4 = 0;
                PdaScreen.unk_10_0 = 2;
            }
            break;
        case 2:
            if (F_080C2BD0()) {
                PdaScreen.unk_12 = 0;
                PdaScreen.unk_10_0 = 3;
            }
            break;
        case 3:
            if (F_080C3140()) {
                PdaScreen.unk_0_13 = 2;
                PdaScreen.unk_0_15 = 0;
                PdaScreen.unk_4 = 0;
                PdaScreen.unk_10_0 = 4;
            }
            break;
        case 4:
            if (F_080C2BD0()) {
                PdaScreen.unk_12 = 0;
                PdaScreen.unk_10_0 = 5;
            }
            break;
        case 5:
            if (F_080C3800()) {
                PdaScreen.unk_12 = 0;
                PdaScreen.unk_14 = 0;
                PdaScreen.unk_0_13 = 0;
                PdaScreen.unk_0_15 = 15;
                PdaScreen.unk_4 = 0;
            }
            break;
    }
}
