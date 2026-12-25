#include "global.h"
#include "game/pack_draw.h"
#include "structs/PackHeader.h"
#include "structs/PackOpening.h"

void DrawPackCards(u16 pack, u16 *cards);

/* draws the cards of each and puts them after those opened before */
void OpenPacks(u16 pack, u16 count) {
    s32 size = pack_headers[pack].cards_per_pack;
    s32 i;

    for (i = 0; i < count; i++) {
        u16 cards[size];
        s32 j;

        DrawPackCards(pack, cards);
        for (j = 0; j < size; j++) {
            PackOpening.cards[PackOpening.card_count].pack = pack;
            PackOpening.cards[PackOpening.card_count].rarity = DRAWN_RARITY(cards[j]);
            PackOpening.cards[PackOpening.card_count++].card = DRAWN_NUMBER(cards[j]);
        }
    }
}
