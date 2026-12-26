#include "global.h"
#include "game/pda.h"

s32 DrawPdaLinkEntries(void);
void ClearCardTrade(void);
s32 RunCardTrade(void);
void LoadPdaScreen(void);
s32 ShowPdaLinkText(void);
s32 FadeInPda(void);

/* 1 once it is over */
s32 RunPdaCardTrade(void) {
    switch (PdaScreen.link_duel_step) {
        case 0:
            if (DrawPdaLinkEntries()) PdaScreen.link_duel_step = 1;
            break;
        case 1:
            ClearCardTrade();
            PdaScreen.link_duel_step = 3;
            break;
        case 3:
            if (RunCardTrade()) PdaScreen.link_duel_step = 4;
            break;
        case 4:
            LoadPdaScreen();
            PdaScreen.link_duel_step = 5;
            break;
        case 5:
            if (ShowPdaLinkText()) PdaScreen.link_duel_step = 7;
            break;
        case 7:
            if (FadeInPda()) {
                PdaScreen.link_duel_step = 0;
                PDA_SLIDE_IN(15);
                return 1;
            }
            break;
    }
    return 0;
}
