#include "global.h"
#include "structs/SaveData.h"

s32 CountCardInFusionDeck(u32 deck, u16 card);

/* the copies of a card in a saved deck's main deck; other numbers go to the function for the fusion deck */
s32 CountCardInMainDeck(u32 deck, u16 card) {
    if (deck <= 7) {
        s32 i, copies;

        for (i = 0, copies = 0; i < SaveData.decks[deck].main_count; i++)
            if (SaveData.main_decks[deck][i] == card) copies++;
        return copies;
    }
    return CountCardInFusionDeck(deck, card);
}
