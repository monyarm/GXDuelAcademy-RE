#include "global.h"
#include "game/duel.h"
#include "card_types.h"
#include "structs/DuelField.h"

u16 CardMatchesFilter(u32 location, enum CardId, enum ZoneMask, u32);
u16 CardHasAttribute(u32 location, Attribute32 attribute);

/* only face-up ones; all but the one at `location` */
s32 CountOtherMonstersWithAttribute(u32 player, u32 attribute, u32 location) {
    s32 count = 0;
    s32 i;

    for (i = 0; i < 5; i++) {
        u32 other = DUEL_FIELD->select.field[player][i];

        if (other != LOCATION_NONE && other != location && CardMatchesFilter(other, 0, 1, 14) &&
            CardHasAttribute(other, attribute))
            count++;
    }
    return count;
}
