#include "global.h"
#include "structs/Duelist.h"
#include "card_types.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void SetTargetSelectRequest(u32 player, enum TargetRequest request, u32 card, u32 source);
void QueueShowDeckTopCard(u32 player, u32 location);

static inline u16 LowHalf(s32 word) {
    return word;
}

static inline u16 HighHalf(s32 word) {
    return (u32)word >> 16;
}

/* used only by cut card 5541 (Reversal Quiz; name from the Konami card id, YGOPRODeck): the player says whether the
   top card of the Deck is a monster, a Spell or a Trap Card, and if that is right the players swap Life Points */
enum EffectHandlerStep EffectCut5541(struct CardEffectArgs *args)
{
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (Duelist[args->player].deck_count == 0) return EFFECT_HANDLER_STEP_DONE;
            SetTargetSelectRequest(args->player, REQUEST_CARD_TYPE, 0, 0);
            return EFFECT_HANDLER_STEP_127;
        default: {
            s32 right;
            s32 card = LOCATION_CARD(Duelist[args->player].deck[0]).card;

            right = 0;
            switch (CARD_STATS_RACE(card_stats[card])) {
                case TYPE_SPELL:
                    if (DUEL_FIELD->select.answers[0] == 1) right = 1;
                    break;
                case TYPE_TRAP:
                    if (DUEL_FIELD->select.answers[0] == 2) right = 1;
                    break;
                default:
                    if (DUEL_FIELD->select.answers[0] == 0) right = 1;
                    break;
            }
            QueueShowDeckTopCard(args->player, Duelist[args->player].deck[0]);
            if (right) {
                s32 own = Duelist[args->player].life_points;
                s32 more = own - Duelist[1 - args->player].life_points;

                if (more > 0) {
                    QueueActionParams(PLAYER_ACTION(args->player, ACTION_DAMAGE), LowHalf(more),
                                      HighHalf(more));
                    QueueActionParams(PLAYER_ACTION(1 - args->player, ACTION_GAIN_LP), LowHalf(more),
                                      HighHalf(more));
                }
                if (more < 0) {
                    more = -more;
                    QueueActionParams(PLAYER_ACTION(args->player, ACTION_GAIN_LP), LowHalf(more),
                                      HighHalf(more));
                    QueueActionParams(PLAYER_ACTION(1 - args->player, ACTION_DAMAGE), LowHalf(more),
                                      HighHalf(more));
                }
            }
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
