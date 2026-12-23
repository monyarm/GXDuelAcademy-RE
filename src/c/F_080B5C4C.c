#include "global.h"

extern u32 related_cards_ritual_spells;

s32 F_080B5C4C(u16 a0) {
    return FindRelatedCards(&related_cards_ritual_spells, 21, a0);
}
