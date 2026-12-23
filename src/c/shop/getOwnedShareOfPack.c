#include "global.h"
#include "structs/MapMenu.h"
#include "packs.h"
#include "structs/SaveData.h"

u16 CardIdToNumber(u16 id);

struct PackSlot
{
    const u16 *cards;
    u16 count;
    u16 unk_6;
};
struct PackHeader
{
    const struct PackSlot *slots; /* five, by rarity */
    u16 cards;
    u16 unk_6;
    u8 unk_8[8];
};
extern const struct PackHeader pack_headers[];

/* how much of a pack's cards the player owns, in tenths of a percent */
u16 GetOwnedShareOfPack(u16 pack) {
    u16 total = 0;
    u16 owned = 0;
    const struct PackHeader *header;
    s32 i, k;

    if (pack > PACK_COUNT - 1) return 0;
    header = &pack_headers[pack];
    for (i = 0; i < 5; i++) {
        s32 count = header->slots[i].count;
        for (k = 0; k < count; k++) {
            u8 copies = SaveData.cards[CardIdToNumber(header->slots[i].cards[k]) - 1].count;
            if (copies != 0) owned++;
        }
        total += count;
    }
    return owned * 1000 / total;
}
