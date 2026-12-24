#include "global.h"
#include "structs/DuelState.h"

void InitDuelFieldDisplay(void);

void InitDuelState(void) {
    FastClearMemory(&DuelState, sizeof(DuelState));
    DuelState.overlay = OVERLAY_NONE;
    InitDuelFieldDisplay();
}
