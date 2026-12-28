#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"

s32 FusionRecordIndex(s32 card);
s32 CountEmptyFieldSlots(u32 player);
s32 TargetingModeFilter(u32 target, u32 mode, u32 seen);
s32 ValidateTargetList(s32 player, s32 mode, u8 *list, s32 count, s32 strict);

/* lists the player's Fusion Materials for `mode` in their Monster Card Zones and Graveyard; returns
   the number of them, or 0 when they are not enough */
s32 BuildTargetListCondition(s32 player, u8 mode, u8 *list) {
    s32 seen = 0;
    s32 count = 0;
    s32 i;

    FusionRecordIndex(mode);
    CountEmptyFieldSlots(player);
    for (i = 0; i <= 4; i++) {
        u8 location = DUEL_FIELD->select.field[player][i];

        if (location != LOCATION_NONE) {
            s32 found = TargetingModeFilter(location, mode, seen);

            if (found > 0) {
                list[count++] = location;
                seen |= found;
            }
        }
    }
    for (i = 0; i < Duelist[player].graveyard_count; i++) {
        u8 location = Duelist[player].graveyard[i];
        s32 found = TargetingModeFilter(location, mode, seen);

        if (found > 0) {
            list[count++] = location;
            seen |= found;
        }
    }
    if (ValidateTargetList(player, mode, list, count, 0)) return count;
    return 0;
}
