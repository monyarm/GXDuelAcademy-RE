#include "global.h"
#include "card_ids.h"
#include "card_types.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "card_predicates/is_spirit_monster_cases.inc"
#include "game/duel.h"
#include "game/random.h"

s32 ConditionAHeroEmerges(struct CardEffectArgs *args, u32 target);
u32 CannotBeSpecialSummoned(u32 card);
void QueueShowSummonFromHand(u32 player, u32 location);
void QueueShowCardToGraveyard(u32 player, u32 location);
void MoveCardToGraveyard(u32 player, u32 location, u32 source);

/* picks a card of the hand at random: a monster is Special Summoned, anything else goes to the Graveyard */
enum EffectHandlerStep EffectAHeroEmerges(struct CardEffectArgs *args, u32 target)
{
    s32 can_summon, cards;
    u32 card;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (!ConditionAHeroEmerges(args, target)) return EFFECT_HANDLER_STEP_DONE;
            EffectContext.handler_counter = 0;
            EffectContext.handler_location = 0;
            if (Duelist[args->player].hand_count == 1) return 126;
            EffectContext.handler_step--;
        case 127:
            EffectContext.handler_counter = Random() % Duelist[args->player].hand_count;
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS),
                             Duelist[args->player].hand[EffectContext.handler_counter]);
            EffectContext.handler_location++;
            cards = Duelist[args->player].hand_count;
            if (EffectContext.handler_location < cards * 2) return 127;
            return 126;
        case 126:
            EffectContext.handler_location = Duelist[args->player].hand[EffectContext.handler_counter];
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD),
                             EffectContext.handler_location);
            can_summon = 1;
            card = LOCATION_CARD(EffectContext.handler_location).card;
            switch ((s32)CARD_STATS_RACE(card_stats[card])) {
                case TYPE_SPELL:
                case TYPE_TRAP:
                    can_summon = 0;
                    break;
                default:
                    if (CannotBeSpecialSummoned(card)) can_summon = 0;
                    switch (card_number_to_id[card]) {
                        IS_SPIRIT_MONSTER_CASES
                        can_summon = 0;
                    }
                    break;
            }
            if (can_summon) {
                QueueShowSummonFromHand(args->player, EffectContext.handler_location);
                RecordSpecialSummonAskPosition(args->player, EffectContext.handler_location, 1, 0);
                return 125;
            }
            QueueShowCardToGraveyard(args->player, EffectContext.handler_location);
            MoveCardToGraveyard(args->player, EffectContext.handler_location, args->location);
            return EFFECT_HANDLER_STEP_DONE;
        case 125:
            return 10;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
