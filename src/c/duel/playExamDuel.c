#include "global.h"
#include "structs/DuelState.h"

s32 PlayExamDuel(void) {
    s32 over = 0;

    switch (DuelState.unk_0_0) {
        case 6:
            break;
        default:
            over = (u16)RunDuelFrame();
            break;
    }
    F_0800624C();
    if (over) FadeOutAfterDuel();
    return over;
}
