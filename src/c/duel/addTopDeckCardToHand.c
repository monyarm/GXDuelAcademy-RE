#include "global.h"

void AddTopDeckCardToHand(u32 a0) {
    u8 sp0;
    if (TakeCardFromDeck(a0, 0, &sp0) << 16 != 0) AddCardToHand(a0, sp0);
}
