#include "global.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

/* copies the cards of the saved deck `from` to `to`, not its name */
void CopySavedDeck(s32 to, s32 from) {
    s32 i;

    SaveData.decks[to].main_count = SaveData.decks[from].main_count;
    SaveData.decks[to].side_count = SaveData.decks[from].side_count;
    SaveData.decks[to].fusion_count = SaveData.decks[from].fusion_count;
    for (i = 0; i < 99; i++) {
        SaveData.main_decks[to][i] = SaveData.main_decks[from][i];
        SaveData.side_decks[to][i] = SaveData.side_decks[from][i];
        SaveData.fusion_decks[to][i] = SaveData.fusion_decks[from][i];
    }
    UpdateHeadChecksum();
}
