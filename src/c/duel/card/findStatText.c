#include "global.h"
#include "structs/CardStatText.h"
#include "game/card.h"

s32 FindStatText(u16 card) {
    u32 i = 0;
    u16 id = card_number_to_id[card];

    for (; i <= 9; i++) {
        if (card_stat_text[i].card == id) return i;
    }
    return -1;
}
