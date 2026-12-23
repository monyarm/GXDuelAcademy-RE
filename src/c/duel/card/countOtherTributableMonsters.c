#include "global.h"
#include "structs/DuelField.h"

s32 IsTributingAllowed(u32 player);
u16 CanTributeCard(u32 location, u32, u16);

/* a player's monsters that can be tributed, but not the one at location */
s32 CountOtherTributableMonsters(u32 player, u32 location, u32 a2, u16 a3) {
    s32 count = 0;
    s32 i;

    if (!IsTributingAllowed(player)) return 0;
    for (i = 0; i < 5; i++) {
        u32 other = DUEL_FIELD->select.field[player][i];

        if (other != 255 && other != location && CanTributeCard(other, a2, a3)) count++;
    }
    return count;
}
