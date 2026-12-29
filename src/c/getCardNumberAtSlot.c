#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u8 GetCardLocationAtSlot(u32 player, enum Zone row, u32 column);

u32 GetCardNumberAtSlot(u32 player, u32 row, u32 column) {
    u8 location = GetCardLocationAtSlot(player, row, column);

    return location != LOCATION_NONE ? LOCATION_CARD(location).card : 0;
}
