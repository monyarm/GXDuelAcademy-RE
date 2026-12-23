#include "global.h"
#include "structs/Duelist.h"

extern u32 AiSavedDuelists;

void RestoreDuelistsForAi(void) {
    LoadDataInWordChuncks(&Duelist, &AiSavedDuelists, 22060);
}
