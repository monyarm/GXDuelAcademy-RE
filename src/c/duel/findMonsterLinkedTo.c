#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 CountLinkedCardsNamed(u32 location, enum CardId card, u32 check_negated, u32 link_kinds);

/* LOCATION_NONE without one */
u32 FindMonsterLinkedTo(u32 player, u16 a) {
    s32 zone;

    for (zone = 0; zone <= 4; zone++) {
        u8 location = DUEL_FIELD->select.field[player][zone];

        if (location != LOCATION_NONE && CountLinkedCardsNamed(location, a, 1, MASK_BIT(CARD_LINK_EQUIP)))
            return location;
    }
    return LOCATION_NONE;
}
