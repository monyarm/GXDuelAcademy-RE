#include "global.h"
#include "card_ids.h"
#include "card_predicates/exodia_piece_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/AiSummon.h"
#include "structs/Duelist.h"

enum NormalSummonWays GetNormalSummonWays(u32 player, u32 location);

/* the monster with the lowest ATK, or DEF, in the hand that can be Normal Summoned: its location and that value << 16,
   or LOCATION_NONE */
s32 FindWeakestAiHandMonster(s32 player, u16 by_defense, u16 levels) {
    s32 lowest = 99999;
    s32 found = LOCATION_NONE;
    s32 i;

    for (i = 0; i < Duelist[player].hand_count; i++) {
        u32 at = Duelist[player].hand[i];
        u8 side;
        s32 place, zone, usable;
        u32 level;

        if (at == LOCATION_NONE) continue;
        place = LOCATION_CARD(at).zone;
        side = place >> 7;
        zone = PLACE_ZONE(place);
        level = LOCATION_CARD(at).level;
        usable = 0;
        if (!(GetNormalSummonWays(1, at) & (NORMAL_SUMMON_NOW | NORMAL_SUMMON_WITH_TRIBUTE))) continue;
        if (zone != ZONE_HAND || side != player) continue;
        TEST_AI_LEVEL(level, levels, usable);
        if (!GetNormalSummonWays(player, at)) usable = 0;
        switch (card_number_to_id[LOCATION_CARD(at).card]) {
            EXODIA_PIECE_CASES
            usable = 0;
            break;
        }
        if (usable) {
            s32 value;

            if (by_defense) value = LOCATION_CARD(at).def;
            else value = LOCATION_CARD(at).atk;
            if (lowest > value) {
                lowest = value;
                found = at;
            }
        }
    }
    if (found != LOCATION_NONE) return HALVES(found, lowest);
    return LOCATION_NONE;
}
