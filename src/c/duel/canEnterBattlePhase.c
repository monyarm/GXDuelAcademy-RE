#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"

u32 CountCardInZones(enum CardId id, u32 player, u32 mode, enum ZoneMask zones, enum CardStateMask flags,
                     u32 first_only);

/* not in the duel's first turn, nor twice in a turn; D.D. Borderline allows none without a Spell in the player's
   Graveyard */
s32 CanEnterBattlePhase(s32 player) {
    if (DUEL_FIELD->select.turn == 0) return 0;
    if (Duelist[player].battle_phase_used && !Duelist[player].end_battle_phase) return 0;
    if (CountCardInZones(CARD_D_D_BORDERLINE, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP, 270,
                         1)) {
        s32 found = 0;
        s32 i;

        for (i = 0; i < Duelist[player].graveyard_count && !found; i++) {
            u8 location = Duelist[player].graveyard[i];

            if (CARD_STATS_RACE(card_stats[LOCATION_U8_CARD(location).card]) == TYPE_SPELL) found = 1;
        }
        if (!found) return 0;
    }
    return 1;
}
