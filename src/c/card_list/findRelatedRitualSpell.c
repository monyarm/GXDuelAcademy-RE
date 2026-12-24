#include "global.h"

extern u32 related_cards_ritual_spells;

s32 FindRelatedRitualSpell(u16 a0) {
    return FindRelatedCards(&related_cards_ritual_spells, 21, a0);
}
