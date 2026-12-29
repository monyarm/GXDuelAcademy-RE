#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/EffectContext.h"

void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void CleanupCardActions(void);
void ProcessCardActions(void);

/* removes every monster in both players' Decks and Graveyards from play */
enum EffectHandlerStep EffectInfernoTempest(struct CardEffectArgs *args)
{
    s32 player, i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    CleanupCardActions();
    for (player = 0; player <= 1; player++) {
        for (i = 0; i < Duelist[player].deck_count; i++) {
            u32 location = Duelist[player].deck[i];

            if (CARD_STATS_IS_MONSTER(card_stats[LOCATION_U8_CARD(location).card]))
                SendCardToGraveyard(
                    location, CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_REMOVED,
                    args->location);
        }
        for (i = 0; i < Duelist[player].graveyard_count; i++) {
            u32 location = Duelist[player].graveyard[i];

            if (CARD_STATS_IS_MONSTER(card_stats[LOCATION_U8_CARD(location).card]))
                SendCardToGraveyard(
                    location, CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_REMOVED,
                    args->location);
        }
    }
    ProcessCardActions();
    for (player = 0; player <= 1; player++) QueueAction(PLAYER_ACTION(player, ACTION_SHUFFLE_DECK));
    return EFFECT_HANDLER_STEP_DONE;
}
