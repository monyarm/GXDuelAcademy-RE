#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/ritual.h"
#include "structs/AiSummon.h"
#include "structs/Duelist.h"
#include "structs/TargetSelect.h"

RitualCheck32 CheckRitualSummon(u32 player, u8 monster, u8 *list, s32 count, u32 check_excess,
                                u32 must_be_exact);
s32 GetMonsterLevelAt(s32 location);
s32 ListRitualCandidates(s32 player, s32 ritual, u8 *candidates);

/* chooses the Tributes for `monster`, summoned by the Ritual Spell at `ritual`; 0 if they are not enough */
s32 PrepareAiRitualSummon(u16 monster, struct AiSummon *summon, s32 ritual) {
    u8 candidates[16];
    u8 tributes[128];
    s32 count, i, j;
    s32 candidate_count = ListRitualCandidates(1, ritual, candidates);
    u32 must_be_exact = 1;

    switch (card_number_to_id[LOCATION_CARD(ritual).card]) {
        case CARD_CONTRACT_WITH_THE_ABYSS:
        case CARD_EARTH_CHANT:
            break;
        default:
            must_be_exact = 0;
    }
    for (j = 0; j < candidate_count; j++) {
        if (candidates[j] == summon->location) {
            count = 0;
            for (i = 0; i < Duelist[1].hand_count; i++) {
                u32 at = Duelist[1].hand[i];

                if (at != LOCATION_NONE && at != summon->location && GetMonsterLevelAt(at) > 0)
                    tributes[count++] = at;
            }
            for (i = 0; i < 5; i++) {
                u32 at = TargetSelect.field[1][i];

                if (at != LOCATION_NONE && at != summon->location && GetMonsterLevelAt(at) > 0)
                    tributes[count++] = at;
            }
            while (1) {
                switch (CheckRitualSummon(1, monster, tributes, count, 1, must_be_exact)) {
                    case RITUAL_POSSIBLE:
                        for (i = 0; i < count; i++) summon->materials[i] = tributes[i];
                        summon->material_count = count;
                        return 1;
                    case RITUAL_TOO_MANY_TRIBUTES:
                        if (count <= 0) return 0;
                        count--;
                        break;
                    default:
                        return 0;
                }
            }
        }
    }
    return 0;
}
