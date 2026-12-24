#include "global.h"
#include "packs.h"
#include "structs/PackHeader.h"
#include "structs/SaveData.h"

s32 IsPackForSale(u32 pack);
u16 GetPackKind(u32 pack);

/* the day's change of the packs in stock: other students buy some, and on Mondays new ones come in */
void RestockPacks(void) {
    s32 pack;
    u32 stock;
    u16 value;

    for (pack = 0; pack < PACK_COUNT; pack++) {
        stock = SaveData.packs[pack].stock;
        if (!IsPackForSale(pack)) continue;
        value = GetPackKind(pack);
        switch (value) {
            case PACK_KIND_THEME:
                if (SaveData.week_day % 7 != 1) continue;
                break;
            case PACK_KIND_EXPERT:
            case PACK_KIND_GIFT:
                if (SaveData.week_day % 7 != 6) continue;
                break;
        }
        value = pack_headers[pack].daily_sales;
        if (value <= stock) SaveData.packs[pack].stock = stock - value;
        else SaveData.packs[pack].stock = 0;
    }
    if (SaveData.week_day % 7 == 1) {
        for (pack = 0; pack < PACK_COUNT; pack++) {
            stock = (u16)((SaveData.week_day / 7 + 1) % pack_headers[pack].restock_weeks);
            switch (pack) {
                case PACK_EXPERT_II:
                case PACK_EXPERT_III:
                case PACK_EXPERT_IV:
                    value = pack - PACK_EXPERT_I;
                    break;
                default:
                    value = 0;
                    break;
            }
            if (IsPackForSale(pack) && stock == value) {
                stock = (u16)(SaveData.packs[pack].stock + pack_headers[pack].restock);
                if (stock > 99) stock = 99;
                SaveData.packs[pack].stock = stock;
            }
        }
    }
}

/* the number of a pack's cards of one rarity */
u16 GetPackTierSize(u16 pack, u16 tier) {
    if (pack < PACK_COUNT && tier < 5) return pack_headers[pack].tiers[tier].count;
    return 0;
}

/* the number of cards that can be in a pack */
u16 GetPackSize(u16 pack) {
    const struct PackHeader *header;
    u16 count = 0;
    s32 i;

    if (pack > PACK_COUNT - 1) return 0;
    header = &pack_headers[pack];
    for (i = 0; i < 5; i++) count += header->tiers[i].count;
    return count;
}
