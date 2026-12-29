#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

void QueueAction(u32 action);
void QueueActionParams(u16 action, u16 card, u16 place);

s32 EffectReversalOfGraves(struct CardEffectArgs *args) {
    s32 player, i;

    if (args->negated) return 0;
    for (player = 0; player < 2; player++) {
        for (i = 0; i < Duelist[player].graveyard_count; i++) {
            enum Zone zone = ZONE_DECK;

            if (IsFusionMonster(LOCATION_U8_CARD(Duelist[player].graveyard[i]).card)) zone = ZONE_FUSION_DECK;
            QueueActionParams(PLAYER_ACTION(args->player, ACTION_MOVE_CARD), Duelist[player].graveyard[i],
                              CARD_PLACE(player, zone, 0, 0, 0));
        }
        for (i = 0; i < Duelist[player].deck_count; i++)
            QueueActionParams(PLAYER_ACTION(args->player, ACTION_MOVE_CARD), Duelist[player].deck[i],
                              CARD_PLACE(player, ZONE_GRAVEYARD, 0, 0, 0));
    }
    for (player = 0; player < 2; player++) QueueAction(PLAYER_ACTION(player, ACTION_SHUFFLE_DECK));
    return 0;
}
