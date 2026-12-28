#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/DuelField.h"

/* LOCATION_NONE without one */
u32 GetFreeTokenSlot(u32 player) {
    s32 slot;

    for (slot = TOKEN_SLOT_FIRST; slot < TOKEN_SLOT_FIRST + TOKEN_SLOT_COUNT; slot++)
        if (Duelist[player].cards[slot].zone == LOCATION_NONE) return LOCATION(player, slot);
    return LOCATION_NONE;
}
