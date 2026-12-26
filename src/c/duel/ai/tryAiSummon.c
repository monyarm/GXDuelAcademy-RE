#include "global.h"
#include "game/duel.h"
#include "structs/AiSummon.h"

u16 PrepareAiSummon(u32 candidate, struct AiSummon *summon);
void TakeCardAway(u8 location, u32 zone);
void PlaceCardAt(u8 location, u32 place);
u32 FindFreeMonsterZone(u32 player, u32 column);

/* makes a summon in the duelists' data only, for the AI to see what the field would be worth; whether it can
   be made */
s32 TryAiSummon(u16 candidate) {
    struct AiSummon summon;
    s32 i;

    if (PrepareAiSummon(candidate, &summon)) {
        u8 at = candidate;
        u32 location;

        for (i = 0; i < summon.material_count; i++) {
            u8 place = summon.materials[i];
            u32 zone = HIGH_BYTE(summon.materials[i]);

            TakeCardAway(place, zone);
            PlaceCardAt(place, CARD_PLACE(1, zone & 31, 0, 0, 0));
        }
        location = (u8)at;
        TakeCardAway(location, 0);
        PlaceCardAt(location, CARD_PLACE(1, ZONE_MONSTER, FindFreeMonsterZone(1, 0), 1, 0));
        return 1;
    }
    return 0;
}
