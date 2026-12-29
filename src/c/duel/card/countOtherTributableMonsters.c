#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 IsTributingAllowed(u32 player);
u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u16 source);

s32 CountOtherTributableMonsters(u32 player, u32 except, enum TributeFor tribute_for, u16 source) {
    s32 count = 0;
    s32 i;

    if (!IsTributingAllowed(player)) return 0;
    for (i = 0; i < 5; i++) {
        u32 other = DUEL_FIELD->select.field[player][i];

        if (other != LOCATION_NONE && other != except && CanTributeCard(other, tribute_for, source)) count++;
    }
    return count;
}
