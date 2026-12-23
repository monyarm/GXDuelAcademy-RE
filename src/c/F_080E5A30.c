#include "global.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

void F_080E5A30(s32 deck) {
    SaveData.decks[deck].unk_20_0 = 0;
    SaveData.decks[deck].unk_20_7 = 0;
    SaveData.decks[deck].unk_20_11 = 0;
    UpdateHeadChecksum();
}
