#include "global.h"

u16 TakeCardFromDeck(u32 player, u32 index, u8 *location);
void AddTopDeckCardToHand(u32 a0) {
    u8 sp0;
    if (TakeCardFromDeck(a0, 0, &sp0)) AddCardToHand(a0, sp0);
}
