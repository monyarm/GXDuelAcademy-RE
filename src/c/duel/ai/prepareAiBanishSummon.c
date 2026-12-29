#include "global.h"
#include "structs/CardStats.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/AiSummon.h"
#include "structs/Duelist.h"

s32 GetBanishCost(s32 location, u8 *attributes);
u16 CardHasAttribute(u32 location, enum Attribute attribute);

/* chooses the monsters in the Graveyard that the AI banishes for the summon; 0 if they are not enough */
s32 PrepareAiBanishSummon(s32 candidate, struct AiSummon *summon) {
    u8 attributes[4];
    s32 cost = GetBanishCost(LOW_BYTE(candidate), attributes);
    s32 n;

    summon->material_count = 0;
    for (n = 0; n < cost; n++) {
        s32 found = 0;
        s32 i;

        for (i = 0; i < Duelist[1].graveyard_count && !found; i++) {
            u32 at = Duelist[1].graveyard[i];

            if (at != LOCATION_NONE && CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(at).card]) &&
                CardHasAttribute(at, attributes[n])) {
                s32 is_chosen = 0;
                s32 k;

                for (k = 0; k < summon->material_count && !is_chosen; k++)
                    if (LOW_BYTE(summon->materials[k]) == at) is_chosen = 1;
                if (!is_chosen) {
                    summon->materials[n] = AI_MATERIAL(at, ZONE_REMOVED);
                    summon->material_count++;
                    found = 1;
                }
            }
        }
    }
    if (summon->material_count < cost) return 0;
    return 1;
}
