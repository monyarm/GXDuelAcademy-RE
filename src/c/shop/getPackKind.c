#include "global.h"
#include "packs.h"
#include "structs/PackHeader.h"

s32 GetPackKind(u16 pack) {
    if (pack < PACK_EFFECT_MONSTERS) return PACK_KIND_BASIC;
    if (pack < PACK_EXPERT_I) return PACK_KIND_COLLECTION;
    if (pack < PACK_THE_HERO) return PACK_KIND_EXPERT;
    if (pack < PACK_DOROTHYS_GIFT) return PACK_KIND_THEME;
    if (pack == PACK_DOROTHYS_GIFT) return PACK_KIND_GIFT;
    return PACK_KIND_NONE;
}
