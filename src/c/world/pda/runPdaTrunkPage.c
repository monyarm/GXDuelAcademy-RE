#include "global.h"
#include "structs/PdaScreen.h"

s32 F_080C4E78(void);
s32 InitTrunkList(void);
s32 F_080C0974(void);
s32 F_080C09B0(void);
s32 F_080C0A30(void);
s32 F_080C0A54(void);
void LoadPdaScreen(void);
s32 F_080C51C4(void);

/* the PDA's trunk page */
void RunPdaTrunkPage(void) {
    switch (PdaScreen.unk_10_0) {
        case 0:
            if (F_080C4E78()) PdaScreen.unk_10_0 = 1;
            break;
        case 1:
            if (InitTrunkList()) PdaScreen.unk_10_0 = 2;
            break;
        case 2:
            if (F_080C0974()) PdaScreen.unk_10_0 = 3;
            break;
        case 3:
            if (F_080C09B0()) PdaScreen.unk_10_0 = 4;
            break;
        case 4:
            if (F_080C0A30()) PdaScreen.unk_10_0 = 5;
            break;
        case 5:
            if (F_080C0A54()) {
                LoadPdaScreen();
                PdaScreen.unk_10_0 = 7;
            }
            break;
        case 7:
            if (F_080C51C4()) {
                PdaScreen.unk_10_0 = 0;
                PdaScreen.unk_14 = 0;
                PdaScreen.unk_0_13 = 0;
                PdaScreen.unk_0_15 = 15;
                PdaScreen.unk_4 = 0;
            }
            break;
    }
}
