#include "global.h"
#include "structs/DuelState.h"

s32 IsChainShown(void) {
    enum DuelOverlay overlay = DuelState.overlay;

    if (overlay == OVERLAY_CHAIN) return 1;
    return 0;
}
