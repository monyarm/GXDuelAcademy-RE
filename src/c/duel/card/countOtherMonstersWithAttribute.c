#include "global.h"
#include "card_types.h"
#include "structs/DuelField.h"

u16 CardMatchesFilter(u32 location, u32, u32, u32);
u16 CardHasAttribute(u32 location, u32 attribute);

/* a player's face-up monsters of an attribute, but not the one at location */
s32 CountOtherMonstersWithAttribute(u32 player, u32 attribute, u32 location) {
    s32 count = 0;
    s32 i;

    for (i = 0; i < 5; i++) {
        u32 other = DUEL_FIELD->select.field[player][i];

        if (other != 255 && other != location && CardMatchesFilter(other, 0, 1, 14) &&
            CardHasAttribute(other, attribute))
            count++;
    }
    return count;
}
