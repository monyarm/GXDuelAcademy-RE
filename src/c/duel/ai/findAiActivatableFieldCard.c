#include "global.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 CanActivateOutsideChain(u32 player, u32 location);
u16 AiWantsToActivate(u32 player, u32 location);
u16 HasTargetForAi(u32 location);

/* the location of a set Spell or Trap `id` the AI wants to activate now, or LOCATION_NONE */
s32 FindAiActivatableFieldCard(s32 player, CardId16 id) {
    s32 i;

    for (i = ZONE_SPELL_TRAP; i <= ZONE_FIELD; i++) {
        u32 location = DUEL_FIELD->select.field[player][i];
        u32 face_up = LOCATION_U8_CARD(location).face_up;
        u32 card = LOCATION_U8_CARD(location).card;

        switch (PLACE_ZONE(LOCATION_U8_CARD(location).zone)) {
            case ZONE_SPELL_TRAP:
            case ZONE_FIELD:
                if (face_up || !TestCardFlagAt(location, CARD_FLAG_SET_CARD_READY)) continue;
                if (card_number_to_id[card] != id) continue;
                if (!CanActivateOutsideChain(player, location) || !AiWantsToActivate(player, location))
                    continue;
                if (CARD_STATS_RACE(card_stats[card]) == TYPE_SPELL &&
                    CARD_STATS_SUBTYPE(card_stats[card]) == SUBTYPE_EQUIP) {
                    if (HasTargetForAi(location)) return LOW_BYTE(location);
                } else {
                    return location;
                }
        }
    }
    return LOCATION_NONE;
}
