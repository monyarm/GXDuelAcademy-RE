#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 FindCardInZones(enum CardId card, u32 except, u16 players, enum ZoneMask zones, enum CardStateMask states,
                    u16 first_only, u8 *found);
void QueueHighlightCard(u32 player, u32 location);
void InflictDamage(s32 player, s32 amount);

/* two targets that hold a number, the numbers counted from 0 */
static inline u32 TargetNumber(struct CardEffectArgs *args, u32 n) {
    return TARGETS_AS_NUMBER(args, n * 2);
}

enum EffectHandlerStep EffectGainLp(struct CardEffectArgs *args)
{
    s32 i, j, player;
    u8 princess[2]; /* the last Fire Princess of each player */
    s32 princess_count[2];

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_MOOYAN_CURRY:
        case CARD_MARIE_THE_FALLEN_ONE:
            GainLifePoints(args->player, 200);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_BLUE_MEDICINE:
            GainLifePoints(args->player, 400);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_MYSTERIOUS_PUPPETEER:
        case CARD_RED_MEDICINE:
            GainLifePoints(args->player, 500);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_GOBLINS_SECRET_REMEDY:
            GainLifePoints(args->player, 600);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_SOUL_OF_THE_PURE:
        case CARD_CURE_MERMAID:
            GainLifePoints(args->player, 800);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_DIAN_KETO_THE_CURE_MASTER:
        case CARD_SKULL_MARK_LADYBUG:
            GainLifePoints(args->player, 1000);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_ZOLGA:
            GainLifePoints(args->player, 2000);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_RAIN_OF_MERCY:
            /* what GainLifePoints does, but both players gain before the first Fire Princess answers */
            for (i = 0; i < 2; i++) {
                player = i != 0 ? OPPONENT(args->player) : args->player;
                princess_count[player] =
                    FindCardInZones(CARD_FIRE_PRINCESS, LOCATION_NONE, MASK_BIT(player), ZONE_MASK_MONSTER,
                                    STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0, &princess[player]);
                QueueActionParams(PLAYER_ACTION(player, ACTION_GAIN_LP), WORD_PARAMS(1000));
            }
            for (i = 0; i < 2; i++) {
                player = i != 0 ? OPPONENT(args->player) : args->player;
                if (princess_count[player] > 0 && princess[player] != LOCATION_NONE) {
                    QueueHighlightCard(player, princess[player]);
                    for (j = 0; j < princess_count[player]; j++) InflictDamage(OPPONENT(player), 500);
                }
            }
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_BURNING_ALGAE:
            GainLifePoints(OPPONENT(args->player), 1000);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_ALTAR_FOR_TRIBUTE:
            GainLifePoints(args->player, TARGETS_AS_NUMBER(args, 0));
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_MYSTIK_WOK:
            /* behind the Tributed monster and the answer lie its ATK and its DEF */
            GainLifePoints(args->player, TargetNumber(args, args->targets[1] + 1));
            return EFFECT_HANDLER_STEP_DONE;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
