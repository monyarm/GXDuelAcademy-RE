#include "global.h"
#include "structs/TextState.h"
#include "game/card.h"

/* pairs of cards that count as the same card */
extern const struct
{
    u16 id;
    u16 other_id;
} same_name_cards[26];

/* how many other cards count as this one (card number) */
u16 CountSameNameCards(u16 card) {
    u16 count;
    u32 i;
    u16 id;

    for (count = 0, i = 0, id = card_number_to_id[card]; i < 26; i++)
        if (id == same_name_cards[i].id) count++;
    return count;
}

/* the first of them, or 0 */
u32 GetFirstSameNameCard(u16 card) {
    u32 i;

    for (i = 0; i < 26; i++)
        if (card_number_to_id[card] == same_name_cards[i].id)
            return (u16)CardIdToNumber(same_name_cards[i].other_id);
    return 0;
}
