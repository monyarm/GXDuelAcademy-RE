#include "global.h"
#include "card_ids.h"
#include "card_predicates/exodia_piece_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/AiSummon.h"
#include "structs/Duelist.h"

enum NormalSummonWays GetNormalSummonWays(u32 player, u32 location);
s32 CannotBeSpecialSummoned(u16 card);
s32 IsFlipEffectMonster(u16 card);

/* the monster with the highest ATK, or DEF, in the hand that can be Normal Summoned: its location and that value << 16,
   or LOCATION_NONE. Without `by_defense` a Flip Effect Monster with less ATK than the opponent has Life Points is left
   out */
s32 FindBestAiHandMonster(s32 player, u16 by_defense, u16 levels) {
    s32 highest = 0;
    s32 found = LOCATION_NONE;
    s32 i;

    for (i = 0; i < Duelist[player].hand_count; i++) {
        u32 at = Duelist[player].hand[i];
        u32 card, level;
        s32 usable;

        if (at == LOCATION_NONE) continue;
        card = LOCATION_CARD(at).card;
        level = LOCATION_CARD(at).level;
        usable = 0;
        if (!(GetNormalSummonWays(1, at) & (NORMAL_SUMMON_NOW | NORMAL_SUMMON_WITH_TRIBUTE))) continue;
        if (CannotBeSpecialSummoned(card)) continue;
        TEST_AI_LEVEL(level, levels, usable);
        if (!GetNormalSummonWays(player, at)) usable = 0;
        if (IsFlipEffectMonster(LOCATION_CARD(at).card) &&
            Duelist[1 - player].life_points > (u32)LOCATION_CARD(at).atk && !by_defense)
            usable = 0;
        switch (card_number_to_id[LOCATION_CARD(at).card]) {
            EXODIA_PIECE_CASES
            usable = 0;
            break;
        }
        if (usable) {
            s32 value;

            if (by_defense) value = LOCATION_CARD(at).def;
            else value = LOCATION_CARD(at).atk;
            if (highest < value) {
                highest = value;
                found = at;
            }
        }
    }
    if (found != LOCATION_NONE) return HALVES(found, highest);
    return LOCATION_NONE;
}
