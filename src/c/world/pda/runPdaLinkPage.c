#include "global.h"
#include "game/pda.h"

s32 ShowPdaLinkText(void);
s32 DrawPdaLinkEntries(void);
s32 RunPdaLinkEntries(void);
s32 ClosePdaLinkPage(void);

/* it slides in, runs and slides out */
void RunPdaLinkPage(void) {
    switch (PdaScreen.page_step) {
        case 0:
            if (DrawPdaMenu()) PdaScreen.page_step = 1;
            break;
        case 1:
            if (ShowPdaLinkText()) {
                PDA_SLIDE_IN(15);
                PdaScreen.page_step = 2;
            }
            break;
        case 2:
            if (DrawPdaLinkEntries()) PdaScreen.page_step = 3;
            break;
        case 3:
            if (RunPdaLinkEntries()) {
                PDA_SLIDE_OUT();
                PdaScreen.page_step = 4;
            }
            break;
        case 4:
            if (DrawPdaLinkEntries()) PdaScreen.page_step = 5;
            break;
        case 5:
            if (ClosePdaLinkPage()) {
                CLOSE_PDA_PAGE();
            }
            break;
    }
}
