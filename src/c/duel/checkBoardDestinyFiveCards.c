#include "global.h"
#include "structs/TextState.h"
#include "structs/DuelField.h"
#include "game/duel.h"
#include "card_ids.h"
#include "card_predicates/destiny_board_cases.inc"
#include "game/card.h"

/* whether a player has Destiny Board and all four Spirit Messages in the Spell & Trap Zones */
s32 CheckBoardDestinyFiveCards(s32 player) {
    s32 found = 0;
    s32 i;
    u8 location;

    SWITCH_CARDS_IN_ZONES(i, location, player, ZONE_SPELL_TRAP, ZONE_SPELL_TRAP + 4) {
        DESTINY_BOARD_MARK_CASES(found)
    }
    if (found == DESTINY_BOARD_ALL) return 1;
    return 0;
}
