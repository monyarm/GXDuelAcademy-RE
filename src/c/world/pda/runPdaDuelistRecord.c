#include "global.h"
#include "game/pda.h"
#include "structs/SysState.h"

s32 F_080C23E4(u32 a0, u32 a1, u32 a2, u32 a3);
s32 F_080C2624(void);
s32 ScrollDuelistBio(void);
s32 F_080C27A8(void);
s32 F_080C2804(void);

/* the PDA's record of a duelist */
void RunPdaDuelistRecord(void) {
    switch (PdaScreen.page_step) {
        case 0:
            if (DrawPdaMenu()) PdaScreen.page_step = 1;
            break;
        case 1:
            if (F_080C23E4(SysState.unk_222_7, SysState.unk_224_7, SysState.unk_222_15,
                           SysState.unk_224_15)) {
                PdaScreen.substep = 0;
                PdaScreen.page_step = 2;
            }
            break;
        case 2:
            if (F_080C2624()) {
                PdaScreen.substep = 0;
                PdaScreen.page_step = 3;
            }
            break;
        case 3:
            if (ScrollDuelistBio()) {
                PdaScreen.substep = 0;
                PdaScreen.page_step = 4;
            }
            break;
        case 4:
            if (F_080C27A8()) {
                PdaScreen.substep = 0;
                PdaScreen.page_step = 5;
            }
            break;
        case 5:
            if (F_080C2804()) {
                SysState.unk_222_6 = 0;
                PdaScreen.substep = 0;
                CLOSE_PDA_PAGE();
            }
            break;
    }
}
