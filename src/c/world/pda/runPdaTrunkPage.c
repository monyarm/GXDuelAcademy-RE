#include "global.h"
#include "game/pda.h"

s32 InitTrunkList(void);
s32 FadeInDuelCardList(void);
s32 RunTrunkScreen(void);
s32 FadeOutDuelCardList(void);
s32 CloseDuelCardList(void);
void LoadPdaScreen(void);
s32 FadeInPda(void);

void RunPdaTrunkPage(void) {
    switch (PdaScreen.page_step) {
        case 0:
            if (DrawPdaMenu()) PdaScreen.page_step = 1;
            break;
        case 1:
            if (InitTrunkList()) PdaScreen.page_step = 2;
            break;
        case 2:
            if (FadeInDuelCardList()) PdaScreen.page_step = 3;
            break;
        case 3:
            if (RunTrunkScreen()) PdaScreen.page_step = 4;
            break;
        case 4:
            if (FadeOutDuelCardList()) PdaScreen.page_step = 5;
            break;
        case 5:
            if (CloseDuelCardList()) {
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
