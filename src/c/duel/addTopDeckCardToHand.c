#include "global.h"

u16 TakeCardFromDeck(u32 player, u32 index, u8 *location);
void AddTopDeckCardToHand(u32 player) {
    u8 location;
    if (TakeCardFromDeck(player, 0, &location)) AddCardToHand(player, location);
}
