#include "global.h"

extern u32 related_cards_other;

s32 FindOtherRelatedCards(u16 card) {
    return FindRelatedCards(&related_cards_other, 121, card);
}
