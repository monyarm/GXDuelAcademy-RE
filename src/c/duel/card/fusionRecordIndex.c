#include "global.h"
#include "structs/MapMenu.h"
#include "card_ids.h"
#include "structs/FusionRecord.h"
#include "structs/Duelist.h"
#include "game/duel.h"

extern const u16 card_number_to_id[];

/* the place of a card's Fusion Materials in the table, by binary search; -1 without any */
s32 FusionRecordIndex(s32 location) {
    s32 id = card_number_to_id[LOCATION_CARD(location).card];
    s32 low = 0;
    s32 high = 79;

    while (1) {
        s32 middle = (low + high) / 2;

        if (card_type_category_lut[middle].result == id) return middle;
        if (card_type_category_lut[low].result == id) return low;
        if (card_type_category_lut[high].result == id) return high;
        if (low == high) return -1;
        if (id > card_type_category_lut[middle].result) low = middle;
        if (id < card_type_category_lut[middle].result) high = middle;
        if ((low + high) / 2 == middle) low = high;
    }
}

/* not called; four cut cards, likely the Fusion substitutes */
s32 F_0804FBDC(u16 id) {
    switch (id) {
        case CARD_ORD_4115:
        case CARD_ORD_4264:
        case CARD_ORD_4275:
        case CARD_ORD_4648:
            return 1;
    }
    return 0;
}
