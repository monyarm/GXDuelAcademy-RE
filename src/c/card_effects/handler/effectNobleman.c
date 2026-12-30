#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CanTargetNoblemanOfCrossout(struct CardEffectArgs *args, u32 target);
s32 CanTargetNoblemanOfExtermination(struct CardEffectArgs *args, u32 target);
s32 IsFlipEffectMonster(u16 card);
void BanishCard(u32 player, u32 location, u32 source);
void QueueShowCardToGraveyard(u32 player, u32 location);
void SendSameNameCardsAway(u32 player, u32 card);

/* removes a face-down card from play, and those of its name in both Decks if it is a Flip Effect Monster or a Trap */
enum EffectHandlerStep EffectNobleman(struct CardEffectArgs *args)
{
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (args->target_count != 1) return EFFECT_HANDLER_STEP_DONE;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_NOBLEMAN_OF_CROSSOUT:
                    if (!CanTargetNoblemanOfCrossout(args, args->targets[0])) return EFFECT_HANDLER_STEP_DONE;
                    break;
                case CARD_NOBLEMAN_OF_EXTERMINATION:
                    if (!CanTargetNoblemanOfExtermination(args, args->targets[0]))
                        return EFFECT_HANDLER_STEP_DONE;
                    break;
            }
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_FLIP_CARD), args->targets[0]);
            QueueShowCardToGraveyard(args->player, args->targets[0]);
            BanishCard(args->player, args->targets[0], LOCATION_CARD(args->location).card);
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_NOBLEMAN_OF_CROSSOUT:
                    if (IsFlipEffectMonster(LOCATION_CARD(args->targets[0]).card))
                        return EFFECT_HANDLER_STEP_127;
                    return EFFECT_HANDLER_STEP_DONE;
                case CARD_NOBLEMAN_OF_EXTERMINATION:
                    if (CARD_STATS_RACE(card_stats[LOCATION_CARD(args->targets[0]).card]) == TYPE_TRAP)
                        return EFFECT_HANDLER_STEP_127;
                    return EFFECT_HANDLER_STEP_DONE;
            }
            return EFFECT_HANDLER_STEP_DONE;
        case EFFECT_HANDLER_STEP_127:
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS),
                             Duelist[args->player].deck[0]);
            SendSameNameCardsAway(args->player, LOCATION_CARD(args->targets[0]).card);
            return EFFECT_HANDLER_STEP_126;
        case EFFECT_HANDLER_STEP_126:
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS),
                             Duelist[OPPONENT(args->player)].deck[0]);
            SendSameNameCardsAway(OPPONENT(args->player), LOCATION_CARD(args->targets[0]).card);
            return EFFECT_HANDLER_STEP_125;
        case EFFECT_HANDLER_STEP_125:
            if (Duelist[args->player].deck_count) {
                QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS),
                                 Duelist[args->player].deck[0]);
                QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            }
            if (Duelist[OPPONENT(args->player)].deck_count) {
                QueueActionParam(PLAYER_ACTION(OPPONENT(args->player), ACTION_REFRESH_CARD_STATS),
                                 Duelist[OPPONENT(args->player)].deck[0]);
                QueueAction(PLAYER_ACTION(OPPONENT(args->player), ACTION_SHUFFLE_DECK));
            }
            return EFFECT_HANDLER_STEP_123;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
