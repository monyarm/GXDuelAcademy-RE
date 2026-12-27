#include "global.h"
#include "structs/DuelSettings.h"
#include "structs/DuelState.h"

void LoadCoins(void);

void StartDuelSetup(void) {
    FastClearMemory(&DuelSettings, sizeof(DuelSettings));
    DuelState.starting_player = 0;
    LoadCoins();
}
