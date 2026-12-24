#include "global.h"
#include "game/pda.h"

s32 OpenPdaDuelists(void);
s32 DrawPdaDuelists(void);
s32 RunPdaDuelists(void);
s32 ClosePdaDuelists(void);

/* the duelists' bios and records, with the slides in and out */
void RunPdaDuelistsPage(void) {
    switch (PdaScreen.page_step) {
        case 0:
            if (DrawPdaMenu()) {
                PdaScreen.substep = 0;
                PdaScreen.page_step = 1;
            }
            break;
        case 1:
            if (OpenPdaDuelists()) {
                PDA_SLIDE_IN(20);
                PdaScreen.page_step = 2;
            }
            break;
        case 2:
            if (DrawPdaDuelists()) {
                PdaScreen.substep = 0;
                PdaScreen.page_step = 3;
            }
            break;
        case 3:
            if (RunPdaDuelists()) {
                PDA_SLIDE_OUT();
                PdaScreen.page_step = 4;
            }
            break;
        case 4:
            if (DrawPdaDuelists()) {
                PdaScreen.substep = 0;
                PdaScreen.page_step = 5;
            }
            break;
        case 5:
            if (ClosePdaDuelists()) {
                PdaScreen.substep = 0;
                PdaScreen.page = NULL;
                PDA_SLIDE_IN(15);
            }
            break;
    }
}
