#include "global.h"
#include "game/pda.h"

s32 OpenPdaCalendar(void);
s32 RunPdaCalendar(void);
s32 ClosePdaCalendar(void);

void RunPdaCalendarPage(void) {
    switch (PdaScreen.page_step) {
        case 0:
            if (DrawPdaMenu()) PdaScreen.page_step = 1;
            break;
        case 1:
            if (OpenPdaCalendar()) PdaScreen.page_step = 3;
            break;
        case 3:
            if (RunPdaCalendar()) PdaScreen.page_step = 5;
            break;
        case 5:
            if (ClosePdaCalendar()) {
                CLOSE_PDA_PAGE();
            }
            break;
    }
}
