#include "global.h"

extern u32 related_cards_fusions;

s32 FindRelatedFusion(u16 card) {
    return FindRelatedCards(&related_cards_fusions, 74, card);
}
