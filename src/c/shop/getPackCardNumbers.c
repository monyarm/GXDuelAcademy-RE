#include "global.h"
#include "packs.h"
#include "structs/PackHeader.h"

u16 CardIdToNumber(u16 id);

/* the card numbers of all cards that can be in a pack; returns how many */
u16 GetPackCardNumbers(u16 pack, u16 *numbers) {
    u16 count = 0;
    const struct PackHeader *header;
    s32 i, j;

    if (pack > PACK_COUNT - 1) return 0;
    header = &pack_headers[pack];
    for (i = 0; i < 5; i++) {
        u16 size = header->tiers[i].count;

        for (j = 0; j < size; j++) numbers[count++] = CardIdToNumber(header->tiers[i].cards[j]);
    }
    return count;
}
