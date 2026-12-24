#include "global.h"
#include "game/duel.h"
#include "structs/AiSpecialCard.h"
#include "structs/Duelist.h"

s32 FindBanishRow(u16 card);

/* how many monsters the card at the location wants banished, and of which Attributes */
s32 GetBanishCost(s32 location, u8 *attributes) {
    s32 row = FindBanishRow(LOCATION_CARD(location).card);

    if (row != -1) {
        attributes[0] = ai_special_bank[row].param_a_lo;
        attributes[1] = ai_special_bank[row].param_a_hi;
        return (u8)ai_special_bank[row].param_b;
    }
    return 0;
}
