#include "global.h"
#include "structs/SaveData.h"

u16 CardIdToNumber(u16);
void AddCopiesToTrunk(u32 card, s32 count);
void AddCardToMainDeck(u32 deck, u16 card);

/* puts copies of a card into a deck, giving the player those they lack */
void AddCopiesToSavedDeck(u32 deck, u16 id, s32 count) {
    s32 card = CardIdToNumber(id);
    u8 owned;

    if (card == 0) return;
    owned = SaveData.cards[card - 1].count;
    if (owned < count) AddCopiesToTrunk(card, count - owned);
    for (; count != 0; count--) AddCardToMainDeck(deck, card);
}
