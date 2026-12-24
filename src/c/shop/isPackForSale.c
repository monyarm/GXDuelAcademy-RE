#include "global.h"
#include "structs/PackHeader.h"

extern const u16 card_total_number;
s32 GetCardCollectionCount(u32 character);
s32 GetPackKind(u16 pack);
u16 IsBasicPackForSale(u16 pack);
u16 IsCollectionPackForSale(u16 pack);
u16 IsExpertPackForSale(u16 pack);
u16 IsThemePackForSale(u16 pack);

/* whether the shop sells a pack by now (its stock aside) */
s32 IsPackForSale(u16 pack) {
    switch ((u16)GetPackKind(pack)) {
        case PACK_KIND_BASIC:
            return IsBasicPackForSale(pack);
        case PACK_KIND_COLLECTION:
            return IsCollectionPackForSale(pack);
        case PACK_KIND_EXPERT:
            return IsExpertPackForSale(pack);
        case PACK_KIND_THEME:
            return IsThemePackForSale(pack);
        case PACK_KIND_GIFT: {
            u16 share = GetCardCollectionCount(0) * 1000 / card_total_number;

            if (share >= 900) return 1;
        }
    }
    return 0;
}
