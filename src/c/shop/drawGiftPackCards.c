#include "global.h"
#include "game/card.h"
#include "packs.h"
#include "structs/SaveData.h"

extern const u16 card_total_number;
extern const struct
{
    u16 unk_0;
    u16 unk_2;
    u16 cards;
    u16 price;
    u8 unk_8[8];
} pack_headers[];

s32 Random(void);
u16 GetCardCollectionCount(u32);
u16 IsCardDrawn(u16 card, u16 *cards, u16 count); /* whether it is among the cards drawn */

/* draws the cards of Dorothy's Gift: up to a third of them ones the player does not have, the others any */
void DrawGiftPackCards(u16 *cards) {
    s32 size = pack_headers[PACK_DOROTHYS_GIFT].cards;
    s32 drawn = 0;
    s32 missing = (u16)(card_total_number - GetCardCollectionCount(0));
    s32 i = 0;
    u16 third = size / 3u;
    s32 card;

    for (; i < missing && i < third; i++) {
        u16 pick = Random() % missing;
        u16 n = 0;

        for (card = 1; card <= card_total_number; card++) {
            if ((u8)SaveData.cards[card - 1].count == 0) {
                if (n == pick) {
                    if (!IsCardDrawn(card, cards, drawn)) cards[drawn++] = card & 0x1FFF;
                    break;
                }
                n++;
            }
        }
    }
    while (drawn < size) {
        u16 pick = Random() % card_total_number + 1;

        if (!IsCardDrawn(pick, cards, drawn)) cards[drawn++] = pick & 0x1FFF;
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
