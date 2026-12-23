#include "global.h"
#include "structs/Duelist.h"

extern u32 AiSavedDuelists;

void F_08071B84(void) {
    LoadDataInWordChuncks(&Duelist, &AiSavedDuelists, 22060);
}
