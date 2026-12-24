#include "global.h"
#include "game/pda.h"

s32 F_080B0234(s32);
s32 F_080B0744(void);
u32 F_080B06F4(void);
void LoadPdaScreen(void);
s32 FadeInPda(void);

void RunPdaDeckList(void) {
    switch (PdaScreen.page_step) {
        case 0:
            if (DrawPdaMenu()) PdaScreen.page_step = 1;
            break;
        case 1:
            if (F_080B0234(0)) PdaScreen.page_step = 3;
            break;
        case 3:
            if (F_080B0744()) PdaScreen.page_step = 5;
            break;
        case 5:
            if (F_080B06F4()) {
                LoadPdaScreen();
                PdaScreen.page_step = 7;
            }
            break;
        case 7:
            if (FadeInPda()) {
                CLOSE_PDA_PAGE();
            }
            break;
    }
}
