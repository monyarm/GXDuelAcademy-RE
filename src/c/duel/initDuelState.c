#include "global.h"
#include "structs/DuelState.h"

void InitDuelFieldDisplay(void);

void InitDuelState(void) {
    FastClearMemory(&DuelState, sizeof(DuelState));
    DuelState.unk_0_0 = 0;
    InitDuelFieldDisplay();
}
