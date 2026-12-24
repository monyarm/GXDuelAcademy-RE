#include "global.h"
#include "game/pda.h"

s32 InitTrunkList(void);
s32 F_080C0974(void);
s32 F_080C09B0(void);
s32 F_080C0A30(void);
s32 F_080C0A54(void);
void LoadPdaScreen(void);
s32 F_080C51C4(void);

/* the PDA's trunk page */
void RunPdaTrunkPage(void) {
    switch (PdaScreen.page_step) {
        case 0:
            if (DrawPdaMenu()) PdaScreen.page_step = 1;
            break;
        case 1:
            if (InitTrunkList()) PdaScreen.page_step = 2;
            break;
        case 2:
            if (F_080C0974()) PdaScreen.page_step = 3;
            break;
        case 3:
            if (F_080C09B0()) PdaScreen.page_step = 4;
            break;
        case 4:
            if (F_080C0A30()) PdaScreen.page_step = 5;
            break;
        case 5:
            if (F_080C0A54()) {
                LoadPdaScreen();
                PdaScreen.page_step = 7;
            }
            break;
        case 7:
            if (F_080C51C4()) {
                CLOSE_PDA_PAGE();
            }
            break;
    }
}
