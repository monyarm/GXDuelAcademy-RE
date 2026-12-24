#include "global.h"
#include "structs/CardEffect.h"

s32 FindCardEffect(u32);

u32 GetCardEffectFlags(u16 a0) {
    s32 v = FindCardEffect(a0);
    if (v >= 0) return card_effect_table[v].flags;
    return 0;
}
