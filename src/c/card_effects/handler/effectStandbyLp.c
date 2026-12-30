#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void InflictDamage(s32 player, s32 amount);

/* Life Points gained or lost in every Standby Phase */
enum EffectHandlerStep EffectStandbyLp(struct CardEffectArgs *args)
{
    s32 i, count;

    if (args->event != STANDBY_PHASE) return EFFECT_HANDLER_STEP_DONE;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_SPIRIT_OF_THE_BREEZE:
            if (args->origin == ORIGIN_MONSTER && LOCATION_CARD(args->location).face_up &&
                !LOCATION_CARD(args->location).defense_position &&
                LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_MONSTER)
                GainLifePoints(args->player, 1000);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_DANCING_FAIRY:
            if (args->origin == ORIGIN_MONSTER && LOCATION_CARD(args->location).face_up &&
                LOCATION_CARD(args->location).defense_position &&
                LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_MONSTER)
                GainLifePoints(args->player, 1000);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_CURE_MERMAID:
            if (args->origin == ORIGIN_MONSTER && LOCATION_CARD(args->location).face_up &&
                LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_MONSTER)
                GainLifePoints(args->player, 800);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_MARIE_THE_FALLEN_ONE:
            if (args->origin == ORIGIN_GRAVEYARD &&
                LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_GRAVEYARD)
                GainLifePoints(args->player, 200);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_LAVA_GOLEM:
            if (args->origin == ORIGIN_MONSTER && LOCATION_CARD(args->location).face_up &&
                LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_MONSTER)
                InflictDamage(args->player, 1000);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_BOWGANIAN:
            if (args->origin == ORIGIN_MONSTER && LOCATION_CARD(args->location).face_up &&
                LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_MONSTER)
                InflictDamage(OPPONENT(args->player), 600);
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_WHITE_MAGICIAN_PIKERU:
            if (args->origin == ORIGIN_MONSTER && LOCATION_CARD(args->location).face_up &&
                LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_MONSTER) {
                count = 0;
                for (i = 0; i < 5; i++)
                    if (DUEL_FIELD->select.field[args->player][i] != LOCATION_NONE) count++;
                if (count > 0) GainLifePoints(args->player, count * 400);
            }
            return EFFECT_HANDLER_STEP_DONE;
        case CARD_EBON_MAGICIAN_CURRAN:
            if (args->origin == ORIGIN_MONSTER && LOCATION_CARD(args->location).face_up &&
                LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_MONSTER) {
                count = 0;
                for (i = 0; i < 5; i++)
                    if (DUEL_FIELD->select.field[OPPONENT(args->player)][i] != LOCATION_NONE) count++;
                if (count > 0) InflictDamage(OPPONENT(args->player), count * 300);
            }
            return EFFECT_HANDLER_STEP_DONE;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
