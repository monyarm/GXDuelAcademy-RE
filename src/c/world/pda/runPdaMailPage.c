#include "global.h"
#include "game/pda.h"

s32 OpenDuelRecordScreen(void);
s32 F_080C2BD0(void);
s32 F_080C3140(void);
s32 F_080C3800(void);

/* the PDA's page of messages: list, message and the slides between them */
void RunPdaMailPage(void) {
    switch (PdaScreen.page_step) {
        case 0:
            if (DrawPdaMenu()) {
                PdaScreen.substep = 0;
                PdaScreen.page_step = 1;
            }
            break;
        case 1:
            if (OpenDuelRecordScreen()) {
                PDA_SLIDE_IN(20);
                PdaScreen.page_step = 2;
            }
            break;
        case 2:
            if (F_080C2BD0()) {
                PdaScreen.substep = 0;
                PdaScreen.page_step = 3;
            }
            break;
        case 3:
            if (F_080C3140()) {
                PDA_SLIDE_OUT();
                PdaScreen.page_step = 4;
            }
            break;
        case 4:
            if (F_080C2BD0()) {
                PdaScreen.substep = 0;
                PdaScreen.page_step = 5;
            }
            break;
        case 5:
            if (F_080C3800()) {
                PdaScreen.substep = 0;
                PdaScreen.page = NULL;
                PDA_SLIDE_IN(15);
            }
            break;
    }
}
