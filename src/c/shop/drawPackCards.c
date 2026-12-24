#include "global.h"
#include "packs.h"
#include "structs/PackHeader.h"
#include "structs/SaveData.h"

extern const u16 card_total_number;
extern const u16 thresholds_17F0DC4[];
s32 Random(void);
u16 CardIdToNumber(u16 id);
void DrawGiftPackCards(u16 *cards);
u16 IsCardDrawn(u16 card, u16 *cards, u16 count);

/* takes a pack out of the stock and draws its cards: card numbers, the rarity in the top 3 bits */
void DrawPackCards(u16 pack, u16 *cards) {
    const struct PackHeader *header = &pack_headers[pack];
    s32 luck = Random() % 18000;
    s32 size = header->cards_per_pack;
    s32 drawn = 0;
    const u16 *pool;
    u16 count;
    s32 i;

    if (SaveData.packs[pack].stock) SaveData.packs[pack].stock--;
    if (pack == PACK_DOROTHYS_GIFT) {
        DrawGiftPackCards(cards);
        return;
    }
    /* at most one card is not of the commonest tier */
    for (i = 0; i < 4; i++) {
        s32 tier = 4 - i;

        pool = header->tiers[tier].cards;
        count = header->tiers[tier].count;
        if (luck < thresholds_17F0DC4[i] && pool != NULL && count != 0) {
            u16 card = pool[Random() % count];
            u16 number = CardIdToNumber(card);

            if (number != 0 && number < card_total_number) {
                cards[drawn] = (tier & 7) << 13 | (card & 0x1FFF);
                drawn++;
                break;
            }
        }
    }
    pool = header->tiers[0].cards;
    count = header->tiers[0].count;
    while (drawn < size) {
        u16 card = pool[Random() % count];

        if (!IsCardDrawn(card, cards, drawn)) {
            u16 number = CardIdToNumber(card);

            if (number != 0 && number < card_total_number) cards[drawn++] = card & 0x1FFF;
        }
    }
    for (i = 0; i < size; i++) {
        u16 rarity = (cards[i] & 0xE000) >> 13;
        u16 number = CardIdToNumber(cards[i] & 0x1FFF);

        cards[i] = rarity << 13 | (number & 0x1FFF);
    }
    for (i = 0; i < size; i++) {
        u16 a = Random() % size;
        u16 b = Random() % size;
        u16 swapped = cards[a];

        if (a == b) b = (b + 1) % size;
        cards[a] = cards[b];
        cards[b] = swapped;
    }
}
