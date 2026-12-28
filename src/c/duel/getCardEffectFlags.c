#include "global.h"
#include "structs/CardEffect.h"

s32 FindCardEffect(u32);

u32 GetCardEffectFlags(u16 card) {
    s32 v = FindCardEffect(card);
    if (v >= 0) return card_effect_table[v].flags;
    return 0;
}
