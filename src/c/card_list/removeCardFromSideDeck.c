#include "global.h"
#include "game/deck.h"

/* or from the Fusion Deck, if the Side Deck has none; 0 if neither has */
s32 RemoveCardFromSideDeck(s32 deck, u16 card) {
    s32 i, j;

    if (card == 0) return 0;
    REMOVE_FROM_DECK(side_decks, side_count, deck, card)
    REMOVE_FROM_DECK(fusion_decks, fusion_count, deck, card)
    return 0;
}
