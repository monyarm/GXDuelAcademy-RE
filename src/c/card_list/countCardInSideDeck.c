#include "global.h"
#include "structs/SaveData.h"

s32 CountCardInFusionDeck(u32 deck, u16 card);

/* the copies of a card in a saved deck's side deck; other numbers go to the function for the fusion deck */
s32 CountCardInSideDeck(u32 deck, u16 card) {
    if (deck <= 7) {
        s32 copies = 0, i;

        for (i = 0; i < SaveData.decks[deck].side_count; i++)
            if (SaveData.side_decks[deck][i] == card) copies++;
        return copies;
    }
    return CountCardInFusionDeck(deck, card);
}
