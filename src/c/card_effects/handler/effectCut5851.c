#include "global.h"
#include "structs/Duelist.h"
#include "game/action.h"
#include "game/card.h"
#include "game/effect_list.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

/* Big Burn */
enum EffectHandlerStep EffectCut5851(struct CardEffectArgs *args)
{
    s32 result = 0;
    s32 first = result;
    s32 player, i;

    if (!args->negated) {
        CleanupCardActions();
        for (player = 0; player <= 1; player++) {
            for (i = first; i < Duelist[player].graveyard_count; i++) {
                u32 location = Duelist[player].graveyard[i];

                if (!(CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card]) <= TYPE_REPTILE)) continue;
                SendCardToGraveyard(location, CARD_DESTINATION_REMOVED, args->location);
            }
        }
        ProcessCardActions();
    }
    return result;
}
