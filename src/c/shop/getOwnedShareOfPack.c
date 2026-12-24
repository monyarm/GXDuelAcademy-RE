#include "global.h"
#include "packs.h"
#include "structs/PackHeader.h"
#include "structs/SaveData.h"

u16 CardIdToNumber(u16 id);

/* how much of a pack's cards the player owns, in tenths of a percent */
u16 GetOwnedShareOfPack(u16 pack) {
    u16 total = 0;
    u16 owned = 0;
    const struct PackHeader *header;
    s32 i, k;

    if (pack > PACK_COUNT - 1) return 0;
    header = &pack_headers[pack];
    for (i = 0; i < 5; i++) {
        u16 count = header->tiers[i].count;

        for (k = 0; k < count; k++) {
            u8 copies = SaveData.cards[CardIdToNumber(header->tiers[i].cards[k]) - 1].count;
            if (copies != 0) owned++;
        }
        total += count;
    }
    return owned * 1000 / total;
}
