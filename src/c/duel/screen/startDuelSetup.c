#include "global.h"
#include "structs/DuelSettings.h"
#include "structs/DuelState.h"

void LoadCoins(void);

void StartDuelSetup(void) {
    FastClearMemory(&DuelSettings, sizeof(DuelSettings));
    DuelState.unk_438_0 = 0;
    LoadCoins();
}
