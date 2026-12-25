#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

u16 RunCardAnimationLayout0(void);
u16 RunCardAnimationLayout1(void);
u16 RunCardAnimationLayout2(void);
u16 RunCoinToss(void);
u16 RunDieRoll(void);

s32 RunCardAnimation(void) {
    u32 kind = DuelState.screen_param;

    if (kind <= 7) {
        switch (DuelFieldState.layout) {
            case 0:
                return RunCardAnimationLayout0();
            case 1:
                return RunCardAnimationLayout1();
            case 2:
                return RunCardAnimationLayout2();
        }
    } else {
        switch (kind) {
            case 8:
            case 9:
                return RunCoinToss();
            case 10:
                return RunDieRoll();
        }
    }
    return 1;
}
