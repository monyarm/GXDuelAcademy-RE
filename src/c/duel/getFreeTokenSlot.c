#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/DuelField.h"

/* the location of the player's first free Token slot, 255 without one */
u32 GetFreeTokenSlot(u32 player) {
    s32 slot;

    for (slot = 100; slot < 127; slot++)
        if (Duelist[player].cards[slot].zone == 255) return (player & 1) << 7 | (slot & 127);
    return 255;
}
