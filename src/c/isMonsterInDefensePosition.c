#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u8 GetCardLocationAtSlot(u32 player, enum Zone row, u32 column);

u32 IsMonsterInDefensePosition(u32 player, u32 column) {
    u8 location = GetCardLocationAtSlot(player, 0, column);

    return location != LOCATION_NONE ? LOCATION_CARD(location).defense_position : 0;
}
