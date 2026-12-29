#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/duel.h"
#include "game/random.h"

void PayLifePoints(u32 player, u32 amount);
void QueueShowHandCard(u32 player, u32 location);

/* pays 500 Life Points in the Standby Phase of the opponent to see a random card of their hand; the choice
   flickers over the hand a while */
enum EffectHandlerStep EffectInspection(struct CardEffectArgs *args)
{
    u32 location;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (!(args->origin == ORIGIN_FACE_UP && args->event == 2)) return EFFECT_HANDLER_STEP_DONE;
    if (Duelist[OPPONENT(args->player)].hand_count == 0) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            PayLifePoints(args->player, 500);
            return 127;
        case 127:
            if (Duelist[OPPONENT(args->player)].hand_count == 1) {
                QueueShowHandCard(args->player, Duelist[OPPONENT(args->player)].hand[0]);
                return 10;
            }
            EffectContext.handler_counter = Duelist[OPPONENT(args->player)].hand_count * 5 / 4;
            return 126;
        case 126:
            if (EffectContext.handler_counter == 0) {
                location = Duelist[OPPONENT(args->player)]
                               .hand[(s32)Random() % Duelist[OPPONENT(args->player)].hand_count];
                QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), location);
                QueueShowHandCard(args->player, location);
                return 10;
            }
            EffectContext.handler_counter--;
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS),
                             Duelist[OPPONENT(args->player)]
                                 .hand[(s32)Random() % Duelist[OPPONENT(args->player)].hand_count]);
            return 126;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
