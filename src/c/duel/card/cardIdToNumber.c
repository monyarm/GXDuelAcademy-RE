#include "global.h"
#include "game/card.h"

/* card_number_to_id maps each dense card number (1..card_total_number) to a card id.
   Binary-search the table for card_id and return its dense card number. */
u16 CardIdToNumber(u16 card_id) {
    u16 key = card_id;
    s32 low = 1;
    s32 high = card_total_number + 1;
    s32 prev_low = 1;
    s32 prev_high = high;
    s32 mid;
    u16 id;

    for (;;) {
        mid = (low + high) / 2;
        id = card_number_to_id[mid];
        if (id == key) {
            return (u16)mid;
        }
        if (low == high) {
            return 0;
        }
        if (id < key) {
            low = mid;
        }
        if (id > key) {
            high = mid;
        }
        if (prev_low == low && prev_high == high) {
            return 0;
        }
        prev_low = low;
        prev_high = high;
    }
}
