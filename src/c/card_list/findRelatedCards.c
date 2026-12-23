#include "global.h"
#include "game/card.h"
#include "structs/RelatedCards.h"

/* the card's record in a table sorted by card number, or NULL */
const struct RelatedCards *FindRelatedCards(const struct RelatedCards *records, s32 last, u16 card) {
    s32 id = card_number_to_id[card];
    s32 first = 0;
    s32 index, middle;

    middle = (first + last) / 2;
    while (1) {
        if (records[middle].card == id) {
            index = middle;
            break;
        }
        if (records[first].card == id) {
            index = first;
            break;
        }
        if (records[last].card == id) {
            index = last;
            break;
        }
        if (first == last) return NULL;
        if (id > (s32)records[middle].card) first = middle;
        if (id < (s32)records[middle].card) last = middle;
        if ((first + last) / 2 == middle) first = last;
        middle = (first + last) / 2;
    }
    if (index >= 0) return &records[index];
    return NULL;
}
