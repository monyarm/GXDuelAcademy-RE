#include "global.h"
#include "structs/PdaScreen.h"

s32 F_080C4E78(void);
s32 F_080B0234(s32);
s32 F_080B0744(void);
u32 F_080B06F4(void);
void LoadPdaScreen(void);
s32 F_080C51C4(void);

/* one step of the PDA's deck list */
void F_080C56EC(void) {
    switch (PdaScreen.unk_10_0) {
        case 0:
            if (F_080C4E78()) PdaScreen.unk_10_0 = 1;
            break;
        case 1:
            if (F_080B0234(0)) PdaScreen.unk_10_0 = 3;
            break;
        case 3:
            if (F_080B0744()) PdaScreen.unk_10_0 = 5;
            break;
        case 5:
            if (F_080B06F4()) {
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
