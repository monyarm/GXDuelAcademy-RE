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

s32 ConditionJarRobber(struct CardEffectArgs *args, struct CardEffectArgs *target);
s32 ConditionOnActivation(struct CardEffectArgs *args, struct CardEffectArgs *target);
void DestroyCard(u32 player, u32 location, u32 by);
void DrawCards(u32 player, u32 count);

/* negates the activation of the card `target`, and destroys it in most cases */
enum EffectHandlerStep EffectNegateActivation(struct CardEffectArgs *args, struct CardEffectArgs *target)
{
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (!target) return EFFECT_HANDLER_STEP_DONE;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_CALL_OF_THE_GRAVE:
        case CARD_ROYAL_COMMAND:
            if (!ConditionOnActivation(args, target)) return EFFECT_HANDLER_STEP_DONE;
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_NEGATE), 0);
            break;
        case CARD_ORD_5263:
        case CARD_ORD_5441:
        case CARD_ARMOR_BREAK:
        case CARD_TRAP_JAMMER:
        case CARD_SPELL_STOPPING_STATUTE:
        case CARD_ROYAL_SURRENDER:
            if (!ConditionOnActivation(args, target)) return EFFECT_HANDLER_STEP_DONE;
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_NEGATE), 1);
            if ((u32)LOCATION_SLOT(LOCATION_CARD(target->location).zone) <= ZONE_FIELD)
                DestroyCard(args->player, target->location, args->location);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_MAGIC_JAMMER:
        case CARD_MARYOKUTAI:
        case CARD_DARK_PALADIN:
        case CARD_ANTI_SPELL:
            if (!target) return EFFECT_HANDLER_STEP_DONE;
            if (CARD_STATS_RACE(card_stats[LOCATION_CARD(target->location).card]) != TYPE_SPELL)
                return EFFECT_HANDLER_STEP_DONE;
            if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
                QueueActionParam(PLAYER_ACTION(args->player, ACTION_NEGATE), 1);
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), target->location,
                                  CARD_FLAG_NEGATED);
                return EFFECT_HANDLER_STEP_127;
            }
            if ((u32)LOCATION_SLOT(LOCATION_CARD(target->location).zone) <= ZONE_FIELD)
                DestroyCard(args->player, target->location, args->location);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_SEVEN_TOOLS_OF_THE_BANDIT:
        case CARD_A_TEAM_TRAP_DISPOSAL_UNIT:
            if (!target) return EFFECT_HANDLER_STEP_DONE;
            if (CARD_STATS_RACE(card_stats[LOCATION_CARD(target->location).card]) != TYPE_TRAP)
                return EFFECT_HANDLER_STEP_DONE;
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_NEGATE), 1);
            if ((u32)LOCATION_SLOT(LOCATION_CARD(target->location).zone) <= ZONE_FIELD)
                DestroyCard(args->player, target->location, args->location);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_JAR_ROBBER:
            if (!ConditionJarRobber(args, target)) return EFFECT_HANDLER_STEP_DONE;
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_NEGATE), 0);
            DrawCards(args->player, 1);
            break;
        case CARD_DIVINE_WRATH:
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_NEGATE), 1);
            if ((u32)LOCATION_SLOT(LOCATION_CARD(target->location).zone) <= ZONE_FIELD)
                DestroyCard(args->player, target->location, args->location);
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
