#include "global.h"
#include "game/card.h"
#include "structs/AiSpecialCard.h"

/* the card's place in ai_special_bank, -1 when it has none */
s32 FindBanishRow(u16 card) {
    s32 row = -1;
    u32 i;

    for (i = 0; row == -1 && i < 12; i++)
        if (ai_special_bank[i].card == card_number_to_id[card]) row = i;
    return row;
}
