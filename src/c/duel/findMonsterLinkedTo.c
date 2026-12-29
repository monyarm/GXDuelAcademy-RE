#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 CountLinkedCardsNamed(u32 location, enum CardId, u32, u32);

/* LOCATION_NONE without one */
u32 FindMonsterLinkedTo(u32 player, u16 a) {
    s32 zone;

    for (zone = 0; zone <= 4; zone++) {
        u8 location = DUEL_FIELD->select.field[player][zone];

        if (location != LOCATION_NONE && CountLinkedCardsNamed(location, a, 1, 2)) return location;
    }
    return LOCATION_NONE;
}
