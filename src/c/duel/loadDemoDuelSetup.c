#include "global.h"
#include "structs/DeckPool.h"
#include "game/place_deck_cards.h"

/* the cards of a scripted duel */
void LoadDemoDuelSetup(const struct DeckCard *cards, s32 count) {
    s32 i;
    s32 used[2];

    for (i = 0; i < count; i++) AddDuelCard(cards[i].player, CardIdToNumber(cards[i].id));
    PLACE_DECK_CARDS(cards, count);
}
