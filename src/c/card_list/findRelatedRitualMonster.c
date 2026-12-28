#include "global.h"

extern u32 related_cards_ritual_monsters;

s32 FindRelatedRitualMonster(u16 card) {
    return FindRelatedCards(&related_cards_ritual_monsters, 21, card);
}
