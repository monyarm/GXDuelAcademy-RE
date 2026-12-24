#include "global.h"
#include "game/pda.h"

s32 OpenPdaDuelRecord(void);
s32 F_080C6B94(void);
s32 F_080C6BC0(void);

/* the PDA's page of the player's duel record */
void RunPdaDuelRecordPage(void) {
    switch (PdaScreen.page_step) {
        case 0:
            if (DrawPdaMenu()) PdaScreen.page_step = 1;
            break;
        case 1:
            if (OpenPdaDuelRecord()) PdaScreen.page_step = 3;
            break;
        case 3:
            if (F_080C6B94()) PdaScreen.page_step = 5;
            break;
        case 5:
            if (F_080C6BC0()) {
                CLOSE_PDA_PAGE();
            }
            break;
    }
}
