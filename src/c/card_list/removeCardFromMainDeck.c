#include "global.h"
#include "game/deck.h"

/* or from the Fusion Deck, if the Main Deck has none; 0 if neither has */
s32 RemoveCardFromMainDeck(s32 deck, u16 card) {
    s32 i, j;

    if (card == 0) return 0;
    REMOVE_FROM_DECK(main_decks, main_count, deck, card)
    REMOVE_FROM_DECK(fusion_decks, fusion_count, deck, card)
    return 0;
}
