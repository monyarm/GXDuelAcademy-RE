#include "global.h"

extern u32 related_cards_ritual_spells;

s32 FindRelatedRitualSpell(u16 card) {
    return FindRelatedCards(&related_cards_ritual_spells, 21, card);
}
