#include "global.h"
#include "structs/PdaScreen.h"
#include "structs/SaveData.h"
#include "game/save.h"

extern const u16 D_097F3520[];

/* moves the link page's entries together or apart by PdaScreen.unk_0_15 steps of `last`; 1 once they are there */
u16 F_080C6BD8(u16 last) {
    switch (PdaScreen.unk_0_13) {
        case 0:
            if (++PdaScreen.unk_4 >= D_097F3520[SAVE_ANIMATION_SPEED]) {
                if (PdaScreen.unk_0_15 <= (SAVE_ANIMATION_SPEED + 1) / 4) {
                    PdaScreen.unk_0_13 = 1;
                    PdaScreen.unk_0_15 = 0;
                    PdaScreen.unk_4 = 0;
                    return 1;
                }
                PdaScreen.unk_0_15 = PdaScreen.unk_0_15 - (((SAVE_ANIMATION_SPEED + 1) / 4) + 1);
                PdaScreen.unk_4 = 0;
            }
            break;
        case 2:
            if (++PdaScreen.unk_4 >= D_097F3520[SAVE_ANIMATION_SPEED]) {
                PdaScreen.unk_0_15 = PdaScreen.unk_0_15 + (((SAVE_ANIMATION_SPEED + 1) / 4) + 1);
                if (PdaScreen.unk_0_15 >= last) {
                    PdaScreen.unk_0_13 = 3;
                    PdaScreen.unk_4 = 0;
                    return 1;
                }
                PdaScreen.unk_4 = 0;
            }
            break;
        case 1:
        case 3:
            return 1;
    }
    return 0;
}
