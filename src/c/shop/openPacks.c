#include "global.h"
#include "structs/PackOpening.h"

extern const struct
{
    u16 unk_0;
    u16 unk_2;
    u16 cards;
    u16 price;
    u8 unk_8[8];
} pack_headers[];

void DrawPackCards(u16 pack, u16 *cards); /* card numbers, the rarity in the top 3 bits */

/* opens packs: draws the cards of each and puts them after those opened before */
void OpenPacks(u16 pack, u16 count) {
    s32 size = pack_headers[pack].cards;
    s32 i;

    for (i = 0; i < count; i++) {
        u16 cards[size];
        s32 j;

        DrawPackCards(pack, cards);
        for (j = 0; j < size; j++) {
            PackOpening.cards[PackOpening.card_count].pack = pack;
            PackOpening.cards[PackOpening.card_count].rarity = (cards[j] & 0xE000) >> 13;
            PackOpening.cards[PackOpening.card_count++].card = cards[j] & 0x1FFF;
        }
    }
}
