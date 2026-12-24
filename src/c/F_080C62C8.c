#include "global.h"
#include "game/pda.h"

s32 DrawPdaLinkEntries(void);
void F_080C86CC(void);
s32 RunCardTrade(void);
void LoadPdaScreen(void);
s32 F_080C672C(void);
s32 F_080C51C4(void);

/* one step of the PDA's card trade; 1 once it is over */
s32 F_080C62C8(void) {
    switch (PdaScreen.link_duel_step) {
        case 0:
            if (DrawPdaLinkEntries()) PdaScreen.link_duel_step = 1;
            break;
        case 1:
            F_080C86CC();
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
            if (F_080C672C()) PdaScreen.link_duel_step = 7;
            break;
        case 7:
            if (F_080C51C4()) {
                PdaScreen.link_duel_step = 0;
                PDA_SLIDE_IN(15);
                return 1;
            }
            break;
    }
    return 0;
}
