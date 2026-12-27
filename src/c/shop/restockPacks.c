#include "global.h"
#include "packs.h"
#include "game/calendar.h"
#include "structs/PackHeader.h"
#include "structs/SaveData.h"

s32 IsPackForSale(u32 pack);
u16 GetPackKind(u32 pack);

/* other students buy some packs each day, and on Mondays new ones come in */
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
                if (WEEKDAY(SaveData.today) != MONDAY) continue;
                break;
            case PACK_KIND_EXPERT:
            case PACK_KIND_GIFT:
                if (WEEKDAY(SaveData.today) != SATURDAY) continue;
                break;
        }
        value = pack_headers[pack].sold_per_day;
        if (value <= stock) SaveData.packs[pack].stock = stock - value;
        else SaveData.packs[pack].stock = 0;
    }
    if (WEEKDAY(SaveData.today) == MONDAY) {
        for (pack = 0; pack < PACK_COUNT; pack++) {
            stock = (u16)((SaveData.today / 7 + 1) % pack_headers[pack].restock_interval_weeks);
            switch (pack) {
                RESTOCK_WEEK_OFFSET_CASES(value, pack)
                default:
                    value = 0;
                    break;
            }
            if (IsPackForSale(pack) && stock == value) {
                stock = (u16)(SaveData.packs[pack].stock + pack_headers[pack].restock_amount);
                if (stock > PACK_STOCK_MAX) stock = PACK_STOCK_MAX;
                SaveData.packs[pack].stock = stock;
            }
        }
    }
}

u16 GetPackTierSize(u16 pack, u16 tier) {
    if (pack < PACK_COUNT && tier < 5) return pack_headers[pack].tiers[tier].count;
    return 0;
}

u16 GetPackSize(u16 pack) {
    const struct PackHeader *header;
    u16 count = 0;
    s32 i;

    if (pack > PACK_COUNT - 1) return 0;
    header = &pack_headers[pack];
    for (i = 0; i < 5; i++) count += header->tiers[i].count;
    return count;
}
