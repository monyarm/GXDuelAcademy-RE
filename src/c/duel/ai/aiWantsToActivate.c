#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"

enum CardId GetFieldInEffect(void);
s32 CountMonsters(u32 player);
u16 WouldMonsterHelpAi(u32 location);
s32 PickListCardForAi(u32 card, u32 list);

s32 AiWantsToActivate(s32 player, s32 location) {
    s32 i;

    if (location == LOCATION_NONE) return 0;
    if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) return 0;
    if (CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card]) == TYPE_SPELL &&
        CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(location).card]) == SUBTYPE_FIELD &&
        GetFieldInEffect() == card_number_to_id[LOCATION_CARD(location).card])
        return 0;
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_DARK_HOLE:
            if (WouldMonsterHelpAi(LOCATION_NONE) || !CountMonsters(OPPONENT(player))) return 0;
            return 1;
        case CARD_HEAVY_STORM:
        case CARD_MYSTICAL_SPACE_TYPHOON:
            for (i = ZONE_SPELL_TRAP; i <= ZONE_FIELD; i++) {
                if (DUEL_FIELD->select.field[OPPONENT(player)][i] != LOCATION_NONE) return 1;
            }
            return 0;
        case CARD_PREMATURE_BURIAL:
            if (Duelist[player].life_points < 1000u) return 0;
            return 1;
        case CARD_CHANGE_OF_HEART:
        case CARD_SNATCH_STEAL:
            if (WouldMonsterHelpAi(LOCATION_NONE)) return 0;
            if (Duelist[player].battle_phase_used) return 0;
            return 1;
        case CARD_MONSTER_REBORN:
            if (WouldMonsterHelpAi(LOCATION_NONE)) return 0;
            PickListCardForAi(LOCATION_CARD(location).card, 0);
            return 0;
    }
    return 1;
}
