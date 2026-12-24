#include "global.h"
#include "structs/DuelState.h"

s32 PlayExamDuel(void) {
    s32 over = 0;

    switch (DuelState.overlay) {
        case OVERLAY_SETUP:
            break;
        default:
            over = (u16)RunDuelFrame();
            break;
    }
    RunDuelOverlay();
    if (over) FadeOutAfterDuel();
    return over;
}
