#include "global.h"
#include "structs/AiWork.h"
#include "structs/Duelist.h"

void RestoreDuelistsForAi(void) {
    LoadDataInWordChuncks(&Duelist, &AiSavedDuelists, sizeof(AiSavedDuelists));
}
