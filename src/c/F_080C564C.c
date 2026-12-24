#include "global.h"
#include "game/pda.h"

s32 F_080BF110(void);
s32 F_080BF3F8(void);
s32 F_080BF830(void);

/* a page of the PDA, step by step */
void F_080C564C(void) {
    switch (PdaScreen.page_step) {
        case 0:
            if (DrawPdaMenu()) PdaScreen.page_step = 1;
            break;
        case 1:
            if (F_080BF110()) PdaScreen.page_step = 3;
            break;
        case 3:
            if (F_080BF3F8()) PdaScreen.page_step = 5;
            break;
        case 5:
            if (F_080BF830()) {
                CLOSE_PDA_PAGE();
            }
            break;
    }
}
