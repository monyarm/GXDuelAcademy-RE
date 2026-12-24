#include "global.h"
#include "card_ids.h"
#include "card_predicates/magnet_warrior_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

/* All three Magnet Warriors usable as tributes for Valkyrion, from the field and then the hand */
s32 CanTributeMagnetWarriors(s32 player, s32 source) {
    u16 found = 0;
    s32 i;
    u8 location;
    s32 has_space = 1; /* always set, so the free-slot count below never runs; the original keeps the test */
    SWITCH_CARDS_IN_ZONES_IF(i, location, player, ZONE_MONSTER, ZONE_MONSTER + 4,
                             (u16)CanTributeCard(location, 2, (u16)source)) {
        MAGNET_WARRIOR_MARK_CASES(found)
    }
    if (found == MAGNET_WARRIOR_ALL) return 1;
    SWITCH_CARDS_IN_PILE(i, player, hand) {
        MAGNET_WARRIOR_MARK_CASES(found)
    }
    if (found != MAGNET_WARRIOR_ALL) return 0;
    if (has_space) return has_space;
    if (CountEmptyFieldSlots(player) > 0) return 1;
    return 0;
}
