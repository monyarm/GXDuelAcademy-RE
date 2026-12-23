#include "global.h"
#include "structs/SaveData.h"

/* the copies of a card in a saved deck's fusion deck */
s32 CountCardInFusionDeck(u32 deck, u16 card) {
    if (deck <= 7) {
        s32 copies = 0, i;

        for (i = 0; i < SaveData.decks[deck].fusion_count; i++)
            if (SaveData.fusion_decks[deck][i] == card) copies++;
        return copies;
    }
    return 0;
}
