#include "global.h"
#include "structs/Duelist.h"
#include "game/debug.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/UpkeepCost.h"

extern const struct UpkeepCost upkeep_costs[];
extern const char str_there_are_d_spellcounter[]; /* "There are %d SpellCounter.\n" */
s32 FindUpkeepCost(s32 location);
s32 CountOtherTributableMonsters(u32 player, u32 except, u32 tribute_for, u16 source);
void JustReturnsToo(void);

/* 1 if the player can pay what keeps a card on the field (or it costs nothing) */
s32 CanPayUpkeep(u32 player, u32 location) {
    s32 entry = FindUpkeepCost(location);
    s32 counters = 0;
    s32 i;

    if (entry < 0) return 1;
    switch (upkeep_costs[entry].kind) {
        case 0:
            if ((u32)Duelist[player].life_points > upkeep_costs[entry].amount) return 1;
            break;
        case 1:
            if (CountOtherTributableMonsters(player, location, TRIBUTE_FOR_EFFECT, location) >
                upkeep_costs[entry].amount)
                return 1;
            break;
        case 2:
            for (i = 0; i < 10; i++) {
                u8 at = DUEL_FIELD->select.field[player][i];

                if (at != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(at)))
                    counters += LOCATION_U8_CARD(at).spell_counters;
            }
            DebugPrintf(str_there_are_d_spellcounter, counters);
            JustReturnsToo();
            if (counters >= upkeep_costs[entry].amount) return 1;
            break;
    }
    return 0;
}
