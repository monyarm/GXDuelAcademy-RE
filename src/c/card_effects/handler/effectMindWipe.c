#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectMindWipe(struct CardEffectArgs *args) {
    s32 i;
    s32 opponent = OPPONENT(args->player);
    s32 count = Duelist[opponent].hand_count;
    if (count && !args->negated) {
        CleanupCardActions();
        for (i = 0; i < count; i++)
            SendCardToGraveyard(Duelist[opponent].hand[i], CARD_DESTINATION_DECK_TOP, args->location);
        ProcessCardActions();
        QueueAction(PLAYER_ACTION(opponent, ACTION_SHUFFLE_DECK));
        DrawCards(opponent, count);
    }
    return 0;
}
