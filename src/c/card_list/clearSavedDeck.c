#include "global.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

void ClearSavedDeck(s32 deck) {
    SaveData.decks[deck].main_count = 0;
    SaveData.decks[deck].side_count = 0;
    SaveData.decks[deck].fusion_count = 0;
    UpdateHeadChecksum();
}
