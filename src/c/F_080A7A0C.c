#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

void F_080A4B1C(void);
void F_080A5D10(void);
s32 F_080A4828(void);
void F_080A490C(void);
void F_080A4160(void);
void F_080A4C98(void);
void F_080A50D0(void);
void F_080A5078(void);
void F_080A4E98(void);

/* opens the screen step by step; 1 once it is open */
s32 F_080A7A0C(void) {
    struct Unk1DC *state = SysState.unk_1DC;
    s32 done = 0;

    if (!state->unk_544_6) state->unk_544_6 = 1;
    switch (state->unk_53E) {
        case 0:
            if (state->unk_10_4 == 2 || state->unk_10_4 == 3) {
                F_080A4B1C();
                F_080A5D10();
            }
            state->unk_8 = 0;
            state->unk_53E++;
            break;
        case 1:
            if (state->unk_10_4 == 2 || state->unk_10_4 == 3) {
                if (F_080A4828() == 1) {
                    F_080A490C();
                    state->unk_53E++;
                }
            } else if (state->unk_10_4 == 1) {
                F_080A4160();
                state->unk_53E++;
            }
            break;
        case 2:
            F_080A4C98();
            F_080A50D0();
            state->unk_544_1 = 0;
            state->unk_53E++;
            break;
        default:
            done = 1;
            break;
    }
    if (state->unk_544_1) F_080A5078();
    else F_080A4E98();
    return done;
}
