#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectHeavySlump(struct CardEffectArgs *args) {
    s32 i;
    CleanupCardActions();
    for (i = 0; i < Duelist[OPPONENT(args->player)].hand_count; i++)
        SendCardToGraveyard(Duelist[OPPONENT(args->player)].hand[i], CARD_DESTINATION_DECK_TOP,
                            args->location);
    ProcessCardActions();
    QueueAction(PLAYER_ACTION(!args->player, ACTION_SHUFFLE_DECK));
    DrawCards(OPPONENT(args->player), 2);
    return 0;
}
