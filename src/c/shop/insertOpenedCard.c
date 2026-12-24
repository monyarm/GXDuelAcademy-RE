#include "global.h"
#include "game/gfx.h"
#include "structs/PackOpening.h"

/* puts an opened card in its place among those from `first` to `count`, sorted by card and pack;
   0 when it is there already and only counted */
u16 InsertOpenedCard(struct OpenedCard *cards, u16 first, u16 count, u16 pack, u16 rarity, u16 card) {
    u16 place = count;
    s32 i;

    for (i = first; i < count; i++) {
        u16 other_pack = cards[i].pack;
        u16 other_card = cards[i].card;

        if (card == other_card) {
            if (pack == other_pack) {
                cards[i].count++;
                return 0;
            }
            if (pack < other_pack) {
                place = i;
                break;
            }
        } else if (card < other_card) {
            place = i;
            break;
        }
    }
    for (i = count; i > place; i--) LoadDataInWordChuncks(&cards[i], &cards[i - 1], sizeof cards[0]);
    cards[place].pack = pack;
    cards[place].rarity = rarity;
    cards[place].card = card;
    cards[place].count = 1;
    return 1;
}
