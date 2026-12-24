#include "global.h"
#include "structs/CardStatText.h"
#include "game/card.h"

s32 FindStatText(u16 a0) {
    u32 i = 0;
    u16 id = card_number_to_id[a0];

    for (; i <= 9; i++) {
        if (card_stat_text[i].card == id) return i;
    }
    return -1;
}
