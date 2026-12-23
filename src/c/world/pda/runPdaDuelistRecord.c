#include "global.h"
#include "structs/PdaScreen.h"
#include "structs/SysState.h"

s32 F_080C4E78(void);
s32 F_080C23E4(u32 a0, u32 a1, u32 a2, u32 a3);
s32 F_080C2624(void);
s32 ScrollDuelistBio(void);
s32 F_080C27A8(void);
s32 F_080C2804(void);

/* the PDA's record of a duelist */
void RunPdaDuelistRecord(void) {
    switch (PdaScreen.unk_10_0) {
        case 0:
            if (F_080C4E78()) PdaScreen.unk_10_0 = 1;
            break;
        case 1:
            if (F_080C23E4(SysState.unk_222_7, SysState.unk_224_7, SysState.unk_222_15,
                           SysState.unk_224_15)) {
                PdaScreen.unk_12 = 0;
                PdaScreen.unk_10_0 = 2;
            }
            break;
        case 2:
            if (F_080C2624()) {
                PdaScreen.unk_12 = 0;
                PdaScreen.unk_10_0 = 3;
            }
            break;
        case 3:
            if (ScrollDuelistBio()) {
                PdaScreen.unk_12 = 0;
                PdaScreen.unk_10_0 = 4;
            }
            break;
        case 4:
            if (F_080C27A8()) {
                PdaScreen.unk_12 = 0;
                PdaScreen.unk_10_0 = 5;
            }
            break;
        case 5:
            if (F_080C2804()) {
                SysState.unk_222_6 = 0;
                PdaScreen.unk_12 = 0;
                PdaScreen.unk_10_0 = 0;
                PdaScreen.unk_14 = 0;
                PdaScreen.unk_0_13 = 0;
                PdaScreen.unk_0_15 = 15;
                PdaScreen.unk_4 = 0;
            }
            break;
    }
}
