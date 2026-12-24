#include "global.h"
#include "structs/DuelState.h"

s32 PlayCharacterDuel(void) {
    s32 over = 0;

    switch (DuelState.overlay) {
        case OVERLAY_SETUP:
            break;
        default:
            over = (u16)RunDuelFrame();
            break;
    }
    RunDuelOverlay();
    if (over && (u16)WonFreeDuel()) FadeOutAfterDuel();
    return over;
}
