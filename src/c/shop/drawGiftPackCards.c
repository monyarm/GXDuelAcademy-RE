#include "global.h"
#include "game/pack_draw.h"
#include "game/card.h"
#include "packs.h"
#include "structs/PackHeader.h"
#include "structs/SaveData.h"

extern const u16 card_total_number;
u16 CountCollectedCards(u32);

/* draws the cards of Dorothy's Gift: up to a third of them ones the player does not have, the others any */
void DrawGiftPackCards(u16 *cards) {
    s32 size = pack_headers[PACK_DOROTHYS_GIFT].cards_per_pack;
    s32 drawn = 0;
    s32 missing = (u16)(card_total_number - CountCollectedCards(0));
    s32 i = 0;
    u16 third = size / 3u;
    s32 card;

    for (; i < missing && i < third; i++) {
        u16 pick = Random() % missing;
        u16 n = 0;

        for (card = 1; card <= card_total_number; card++) {
            if (LOW_BYTE(SaveData.cards[card - 1].count) == 0) {
                if (n == pick) {
                    if (!IsCardDrawn(card, cards, drawn)) cards[drawn++] = DRAWN_NUMBER(card);
                    break;
                }
                n++;
            }
        }
    }
    while (drawn < size) {
        u16 pick = Random() % card_total_number + 1;

        if (!IsCardDrawn(pick, cards, drawn)) cards[drawn++] = DRAWN_NUMBER(pick);
    }
    SHUFFLE_DRAWN_CARDS(cards, size, i)
}
