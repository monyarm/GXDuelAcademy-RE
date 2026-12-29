#include "global.h"
#include "game/duel.h"
#include "card_ids.h"
#include "structs/DuelField.h"

u16 CardMatchesFilter(u32 location, enum CardId, enum ZoneMask, u32);
s32 CountLinkedCardsNamed(u32 location, enum CardId card, u32 check_negated, u32 link_kinds);

s32 CountMonstersLinkedTo(u32 player, u16 card) {
    s32 zone, count = 0;

    for (zone = 0; zone < 5; zone++) {
        u32 location = DUEL_FIELD->select.field[player][zone];

        if (CardMatchesFilter(location, 0, 1, 14) &&
            CountLinkedCardsNamed(location, card, 1, MASK_BIT(CARD_LINK_EQUIP)))
            count++;
    }
    return count;
}
